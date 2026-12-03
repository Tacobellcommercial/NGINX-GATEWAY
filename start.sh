#!/bin/sh

cat <<EOF > /apps/site3/.env
CO_PASSWORD=$CO_PASSWORD
EOF

cat <<EOF > /apps/site1/.env
CH_PASSWORD=$CH_PASSWORD
EOF

#innovation hub secrets

cat <<EOF > /apps/site4/.env
MONGO_PASSWORD=$MONGO_PASSWORD
SECRET=$SECRET
CLIENT_SECRET=$CLIENT_SECRET
CLIENT_ID=$CLIENT_ID
ID=$ID
SECOND_ID=$SECOND_ID
EOF


#each website has its own port, start it using app.js
(cd /apps/site1 && PORT=3001 NODE_OPTIONS="--max-old-space-size=120" node /apps/site1/app.js) &
(cd /apps/site2 && PORT=3002 NODE_OPTIONS="--max-old-space-size=120" node /apps/site2/app.js) &
(cd /apps/site3 && PORT=3003 NODE_OPTIONS="--max-old-space-size=120" node /apps/site3/app.js) &
(cd /apps/site4 && PORT=3004 NODE_OPTIONS="--max-old-space-size=120" node /apps/site4/app.js) &
(cd /apps/site5 && PORT=3005 NODE_OPTIONS="--max-old-space-size=120" node /apps/site5/app.js) &

nginx -g "daemon off;"

