<?php

namespace App\Controller;

use App\Entity\Actor;
use App\Form\ActorType;
use App\Repository\ActorRepository;
use Doctrine\ORM\EntityManagerInterface;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class ActorController extends AbstractController
{
    #[Route('/actor', name: 'app_actor')]
    public function index(ActorRepository $actorRepository): Response
    {
        $actors = $actorRepository->findAll();

        return $this->render('actor/index.html.twig', [
            'actors' => $actors
        ]);
    }

    #[Route('/actor/{id<\d+>}', name: 'app_actor_show', methods: ['GET'])]    
    public function show(int $id, ActorRepository $actorRepository): Response
    {
        $actor = $actorRepository->find($id);

        if (!$actor) {
            throw $this->createNotFoundException('Acteur introuvable');
        }

        return $this->render('actor/show.html.twig', [
            'actor' => $actor
        ]);
    }

    #[Route('/actor/create', name: 'app_actor_create', methods: ['GET', 'POST'])]
    public function create(Request $request, EntityManagerInterface $manager): Response
    {
        $actor = new Actor();

        $form = $this->createForm(ActorType::class, $actor);

        $form->handleRequest($request);

        if ($form->isSubmitted() && $form->isValid()) {
        
            $manager->persist($actor); 
            $manager->flush(); 

            $this->addFlash('success', 'L\'acteur a bien été ajouté !');  // message alerte
            
            return $this->redirectToRoute('app_movie');     // retour à la page d'acceuil
        }

        return $this->render('actor/create.html.twig', [
            'form' => $form
        ]);
    }
}
