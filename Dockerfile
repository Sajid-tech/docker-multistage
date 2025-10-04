FROM node:20-alpine3.20 

WORKDIR /app 

COPY package*.json . 
COPY tsconfig.json .
RUN npm install 

COPY . .

# Build the TypeScript files
RUN npm run build

EXPOSE 3000

# CMD ["npm","start"]
CMD ["node", "dist/index.js"]

