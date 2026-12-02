<?php

namespace App\Controller;

use App\Entity\Movie;
use App\Form\MovieType;
use App\Repository\MovieRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class MovieController extends AbstractController
{
    #[Route('/movie', name: 'app_movie', methods: ['GET'])]
    public function index(MovieRepository $movieRepository): Response
    {
        $movies = $movieRepository->findAll();

        return $this->render('movie/index.html.twig', [
            'movies' => $movies
        ]);
    }

    #[Route('/movie/{id<\d+>}', name: 'app_movie_show', methods: ['GET'])]     // /movie/{id<\d+>}  le \d+ signifie que le paramètre doit contenir un ou plusieurs chiffres
    public function show(int $id, MovieRepository $movieRepository): Response
    {
        $movie = $movieRepository->find($id);

        if (!$movie) {
            throw $this->createNotFoundException('Film introuvable');
        }

        return $this->render('movie/show.html.twig', [
            'movie' => $movie
        ]);
    }

    #[Route('/movie/create', name: 'app_movie_create', methods: ['GET', 'POST'])]
    public function create(Request $request, EntityManagerInterface $manager): Response
    {
        $movie = new Movie();

        $form = $this->createForm(MovieType::class, $movie);

        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
        
            $manager->persist($movie);  // Doctrine est informé du contenu
            $manager->flush();  // Doctrine envoi à la base de données

            $this->addFlash('success', 'Le film a bien été ajouté !');  // message alerte
            
            return $this->redirectToRoute('app_movie');     // retour à la page d'acceuil
        }

        return $this->render('movie/create.html.twig', [
            'form' => $form
        ]);
    }
}
