FROM cypress/included:14.5.4
WORKDIR /e2e

# copia os arquivos essenciais do projeto
COPY package.json .
COPY package-lock.json .
COPY cypress.config.js .
COPY cypress ./cypress

# instala dependencias do projeto
RUN npm ci

# comando padrão para rodar os testes
CMD ["npm", "test"]
