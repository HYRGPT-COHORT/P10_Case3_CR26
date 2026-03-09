package com.flight.model;

import javax.validation.constraints.NotEmpty;

public class SearchFlightForm {

    @NotEmpty(message = "Source is required")
    private String source;

    @NotEmpty(message = "Destination is required")
    private String destination;

    public SearchFlightForm() {}

    public SearchFlightForm(String source, String destination) {
        this.source = source;
        this.destination = destination;
    }

    public String getSource() {
        return source;
    }

    public void setSource(String source) {
        this.source = source;
    }

    public String getDestination() {
        return destination;
    }

    public void setDestination(String destination) {
        this.destination = destination;
    }
}