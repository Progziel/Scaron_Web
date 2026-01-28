# Build stage: give it an alias 'build'
#FROM ghcr.io/cirruslabs/flutter:3.27.3 AS build

FROM instrumentisto/flutter:3.35.0 AS build

WORKDIR /app

# Copy pubspec files and get dependencies
COPY . .
RUN flutter pub get

# Build the Flutter web app in release mode
RUN flutter build web --release

# Nginx stage
FROM nginx:alpine

# Remove default Nginx static files
RUN rm -rf /usr/share/nginx/html/*

# Copy built Flutter web app from 'build' stage
COPY --from=build /app/build/web /usr/share/nginx/html

# Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]

#adding test commit to check pipeline