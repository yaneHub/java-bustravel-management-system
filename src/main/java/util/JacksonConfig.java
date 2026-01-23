package util;

import javax.ws.rs.ext.ContextResolver;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;

public class JacksonConfig implements ContextResolver<ObjectMapper> {
	
	private final ObjectMapper mapper;

    public JacksonConfig() {
        mapper = new ObjectMapper();
        mapper.registerModule(new JavaTimeModule()); // ✅ soporte LocalDate y LocalDateTime
    }

    @Override
    public ObjectMapper getContext(Class<?> type) {
        return mapper;
    }
}
