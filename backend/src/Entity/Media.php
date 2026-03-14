<?php

namespace App\Entity;

use App\Repository\MediaRepository;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: MediaRepository::class)]
class Media
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    public function getId(): ?int
    {
        return $this->id;
    }

    #[ORM\Column]
    private string $url;

//    #[ORM\ManyToOne(targetEntity: Event::class, inversedBy: 'media')]
//    private ?Event $event = null;
//
//    #[ORM\ManyToOne(targetEntity: Festival::class, inversedBy: 'media')]
//    private ?Festival $festival = null;
//
//    #[ORM\ManyToOne(targetEntity: CreativeTeam::class, inversedBy: 'media')]
//    private ?CreativeTeam $creativeTeam = null;
//
//    #[ORM\ManyToOne(targetEntity: Branch::class, inversedBy: 'media')]
//    private ?Branch $branch = null;
}
