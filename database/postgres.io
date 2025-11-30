// Use DBML to define your database structure
// Docs: https://dbml.dbdiagram.io/docs

Table relationship {
  id integer [primary key]
  user_id integer
  partner_id integer
  created_at timestamp
  update_at timestamp
}

Table follow {
  id integer [primary key]
  user_id integer
  follower_id integer
  created_at timestamp
  update_at timestamp
}



Table friendship {
  id integer [primary key]
  user_id integer
  friend_id integer
  is_accepted bool
  created_at timestamp
  update_at timestamp
}

Table users {
  id integer [primary key]
  name varchar
  description text
  photo varchar
  city varchar
  interstings text
  created_at timestamp
  update_at timestamp
}

Table posts {
  id integer [primary key]
  title varchar
  body text [note: 'Content of the post']
  user_id integer [not null]
  likes integer
  view_count integer
  created_at timestamp
}

Table hashtags {
  id integer [primary key]
  name varchar
}

Table post_hashtags {
  id integer [primary key]
  post_id integer
  hashtag_id integer
}

Table comments {
  id integer [primary key]
  comment varchar
  author_id integer
  post_id integer
}

Table media {
  name varchar
  user_id integer
  content_link varchar
  content_type varchar
  bucket_name varchar
}

Ref post_comments: comments.post_id > posts.id

Ref author_comments: comments.author_id > users.id

Ref post_hashtag: posts.id > post_hashtags.post_id

Ref hashtags_post: hashtags.id > post_hashtags.hashtag_id

Ref user_posts: posts.user_id > users.id // many-to-one

Ref user_relationship: users.id > relationship.user_id

Ref partner_relationship: relationship.partner_id > users.id

Ref user_friends: users.id > friendship.user_id

Ref friend_users: friendship.friend_id > users.id

Ref user_follow: users.id > follow.user_id

Ref follower_user: follow.follower_id > users.id
