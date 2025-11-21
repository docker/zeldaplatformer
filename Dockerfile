# Use nginx alpine for a lightweight image
FROM nginx:alpine

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy the game HTML file to nginx default directory
COPY zelda-platformer.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start nginx (default command in nginx:alpine)
CMD ["nginx", "-g", "daemon off;"]
