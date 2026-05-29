package com.university.config;

import com.fasterxml.jackson.core.JsonGenerator;
import com.fasterxml.jackson.databind.*;
import com.fasterxml.jackson.databind.module.SimpleModule;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Map;

/**
 * Converts all Map keys to lowercase and dates to ISO strings.
 * Oracle JDBC returns column names in UPPERCASE — this normalizes them.
 */
@Configuration
public class JacksonConfig {

    @Bean
    public ObjectMapper objectMapper() {
        ObjectMapper mapper = new ObjectMapper();
        mapper.disable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS);

        SimpleModule module = new SimpleModule();

        // Serialize java.sql.Timestamp as ISO date string
        module.addSerializer(Timestamp.class, new JsonSerializer<Timestamp>() {
            @Override
            public void serialize(Timestamp ts, JsonGenerator gen, SerializerProvider sp)
                    throws IOException {
                gen.writeString(new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss").format(ts));
            }
        });

        // Serialize java.util.Date as ISO date string
        module.addSerializer(Date.class, new JsonSerializer<Date>() {
            @Override
            public void serialize(Date date, JsonGenerator gen, SerializerProvider sp)
                    throws IOException {
                gen.writeString(new SimpleDateFormat("yyyy-MM-dd").format(date));
            }
        });

        // Serialize Map with lowercase keys
        module.addSerializer(Map.class, new JsonSerializer<Map>() {
            @Override
            public void serialize(Map map, JsonGenerator gen, SerializerProvider serializers)
                    throws IOException {
                gen.writeStartObject();
                for (Object key : map.keySet()) {
                    String lowerKey = key.toString().toLowerCase();
                    gen.writeFieldName(lowerKey);
                    Object val = map.get(key);
                    if (val instanceof Timestamp ts) {
                        gen.writeString(new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss").format(ts));
                    } else if (val instanceof Date d) {
                        gen.writeString(new SimpleDateFormat("yyyy-MM-dd").format(d));
                    } else {
                        serializers.defaultSerializeValue(val, gen);
                    }
                }
                gen.writeEndObject();
            }
        });

        mapper.registerModule(module);
        return mapper;
    }
}
