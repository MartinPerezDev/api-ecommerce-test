#Partimos desde una imagen con node
FROM node:22-alpine

#Definimos la carpeta de trabajo dentro del contenedor
WORKDIR /app

#Primero copiamos package.json y package-lock.json.
#Si el código cambia pero las dependencias no ->
# -> Docker puede reutilizar parte del build.
COPY package*.json ./

#Instalamos las dependencias de producción
#usa el package-lock
RUN npm ci --omit=dev

#Copiamos el resto del proyecto.
COPY . .

#Por defecto, dentro del contenedor vamos ->
# -> a ejecutar la app como producción.
ENV NODE_ENV=production

#La app escucha en el puerto 3000 dentro del contenedor.
EXPOSE 3000

#Este es el comando final que ejecuta el contenedor.
CMD [ "npm", "run", "start" ]