FROM alpine:3.20 AS ngrams
RUN apk add --no-cache curl unzip
RUN curl -fL --retry 3 -o /tmp/ngrams-fr.zip \
      https://languagetool.org/download/ngram-data/ngrams-fr-20150913.zip \
 && mkdir -p /ngrams \
 && unzip -q /tmp/ngrams-fr.zip -d /ngrams \
 && rm /tmp/ngrams-fr.zip

FROM erikvl87/languagetool:latest
COPY --from=ngrams /ngrams /ngrams
ENV langtool_languageModel=/ngrams
