package com.slokam.av.controller;

import com.slokam.av.entity.TheatreRating;
import com.slokam.av.service.TheatreRatingService;
import org.springframework.web.bind.annotation.*;

@io.swagger.v3.oas.annotations.tags.Tag(name = "Theatre Buzzer Ratings")
@RestController
@RequestMapping("/api/v1/theatres/{theatreId}/shows/{showId}/ratings")
public class TheatreRatingController {
    private final TheatreRatingService service;

    public TheatreRatingController(TheatreRatingService service) { this.service = service; }

    @io.swagger.v3.oas.annotations.Operation(summary = "Get the live star count for a show at a theatre")
    @GetMapping
    public TheatreRatingService.RatingSummary summary(@PathVariable String theatreId, @PathVariable String showId) {
        return service.summary(theatreId, showId);
    }

    @io.swagger.v3.oas.annotations.Operation(summary = "Submit a 1–5 star theatre buzzer rating for a show")
    @PostMapping
    public TheatreRating vote(@PathVariable String theatreId,
            @PathVariable String showId, @RequestBody VoteRequest request) {
        return service.vote(theatreId, showId, request.rating(), request.voterId());
    }

    public record VoteRequest(int rating, String voterId) {}
}
