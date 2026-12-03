FROM node:20-alpine

RUN apk add --no-cache nginx git python3 make g++

WORKDIR /apps

#clone 5 public repos, install dependencies for those 5
RUN git clone https://github.com/Tacobellcommercial/clearview-health /apps/site1 && cd /apps/site1 && npm install --omit=dev
RUN git clone https://github.com/Tacobellcommercial/sign-language-demo-website /apps/site2 && cd /apps/site2 && npm install --omit=dev
RUN git clone https://github.com/Tacobellcommercial/coach-outdoor /apps/site3 && cd /apps/site3 && npm install --omit=dev
RUN git clone https://github.com/Tacobellcommercial/innovation-hub /apps/site4 && cd /apps/site4 && npm install --omit=dev
RUN git clone https://github.com/Tacobellcommercial/updated-personal-website /apps/site5 && cd /apps/site5 && npm install --omit=dev


COPY nginx.conf /etc/nginx/nginx.conf
COPY start.sh /start.sh
RUN sed -i 's/\r$//' /start.sh && chmod +x /start.sh

EXPOSE 8080
CMD ["/start.sh"]

