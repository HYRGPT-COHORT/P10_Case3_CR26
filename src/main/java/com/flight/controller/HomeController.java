    package com.flight.controller;

    import com.flight.model.Flight;
    import com.flight.model.SearchFlightForm;
    import com.flight.service.FlightService;
    import org.springframework.beans.factory.annotation.Autowired;
    import org.springframework.stereotype.Controller;
    import org.springframework.ui.Model;
    import org.springframework.validation.BindingResult;
    import org.springframework.web.bind.annotation.GetMapping;
    import org.springframework.web.bind.annotation.ModelAttribute;
    import org.springframework.web.bind.annotation.PostMapping;
    import javax.validation.Valid;
    import java.util.List;

    @Controller
    public class HomeController {

        @Autowired
        private FlightService flightService;

            @GetMapping("/")
            public String home(Model model) {
                model.addAttribute("searchFlightForm", new SearchFlightForm());
                return "home";
            }

        @PostMapping("/search-flights")
        public String searchFlights(@Valid @ModelAttribute("searchFlightForm") SearchFlightForm searchFlightForm,
                                    BindingResult bindingResult,
                                    Model model) {

                if (bindingResult.hasErrors()) {
                return "home";
            }

            List<Flight> flights = flightService.searchFlights(
                    searchFlightForm.getSource(),
                    searchFlightForm.getDestination()
            );

            model.addAttribute("flights", flights);
            model.addAttribute("source", searchFlightForm.getSource());
            model.addAttribute("destination", searchFlightForm.getDestination());

            return "list-flights";
        }
    }
