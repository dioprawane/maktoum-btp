<script lang="ts">
	import { Header, Footer } from '$lib';
	import { onMount } from 'svelte';

	type Project = {
		slug: string;
		title: string;
		category: string;
		type: string;
		location: string;
		year: string;
		surface: string;
		duration: string;
		image: string;
		images: string[];
		imageBefore?: string;
		imageAfter?: string;
		description: string;
		challenge: string;
		featured?: boolean;
	};

	const categories = ['Tous les projets', 'Construction Neuve', 'Gros Œuvre', 'Rénovation'];
	let activeCategory = $state('Tous les projets');

	const projects: Project[] = [
		{
			slug: 'villa-alizes',
			title: 'Villa Les Alizés',
			category: 'Construction Neuve',
			type: 'Construction neuve',
			location: 'Dakar, Almadies',
			year: '2024',
			surface: '450 m²',
			duration: '12 mois',
			image: '/images/projects/villa-alizes.jpg',
			images: ['/images/projects/villa-alizes.jpg', '/images/image1.jpg', '/images/hero-villa.jpg', '/images/image2.jpg'],
			imageBefore: '/images/image1.jpg',
			imageAfter: '/images/hero-villa.jpg',
			description:
				"Création d'une villa contemporaine de standing dans le quartier résidentiel des Almadies. Architecture bioclimatique avec ventilation naturelle, piscine à débordement et jardins paysagés. Matériaux nobles : béton architectonique, bois exotique et grandes baies vitrées.",
			challenge:
				"Concevoir une villa haut de gamme sur un terrain en pente avec vue sur l'océan. Intégration paysagère et utilisation de matériaux nobles adaptés au climat tropical de Dakar.",
			featured: true
		},
		{
			slug: 'residence-teranga',
			title: 'Résidence Téranga',
			category: 'Gros Œuvre',
			type: 'Gros œuvre',
			location: 'Thiès',
			year: '2023',
			surface: '2 400 m²',
			duration: '18 mois',
			image: '/images/projects/residence-teranga.jpg',
			images: ['/images/projects/residence-teranga.jpg', '/images/image3.jpg', '/images/image4.jpg'],
			description:
				"Complexe résidentiel de 24 appartements avec espaces communs, parking souterrain et aire de jeux. Structure béton armé conforme aux normes parasismiques. Un projet qui redéfinit l'habitat collectif de qualité à Thiès.",
			challenge:
				"Livrer un complexe résidentiel de grande envergure dans les délais, tout en maintenant des standards de finition haut de gamme sur chaque appartement."
		},
		{
			slug: 'siege-horizon',
			title: 'Siège Social Horizon',
			category: 'Construction Neuve',
			type: 'Tertiaire',
			location: 'Dakar, Plateau',
			year: '2023',
			surface: '1 800 m²',
			duration: '14 mois',
			image: '/images/projects/siege-horizon.jpg',
			images: ['/images/projects/siege-horizon.jpg', '/images/why-us.jpg', '/images/image1.jpg'],
			description:
				"Immeuble de bureaux et espaces commerciaux dans le quartier d'affaires du Plateau. Façade rideau en verre, climatisation centralisée et aménagements intérieurs sur mesure. Certification environnementale visée.",
			challenge:
				"Construire un bâtiment tertiaire moderne dans un quartier dense, avec des contraintes logistiques fortes et un niveau d'exigence élevé en matière d'efficacité énergétique."
		},
		{
			slug: 'renovation-diamniadio',
			title: 'Centre Commercial Diamniadio',
			category: 'Rénovation',
			type: 'Rénovation complète',
			location: 'Diamniadio',
			year: '2022',
			surface: '3 200 m²',
			duration: '10 mois',
			image: '/images/image2.jpg',
			images: ['/images/image2.jpg', '/images/image3.jpg', '/images/image4.jpg', '/images/image1.jpg'],
			imageBefore: '/images/image3.jpg',
			imageAfter: '/images/image4.jpg',
			description:
				"Rénovation complète d'un centre commercial avec reprise de la structure, mise aux normes électriques et incendie, et création de nouvelles façades. Un espace transformé qui attire désormais 3x plus de visiteurs.",
			challenge:
				"Rénover un bâtiment en activité partielle sans perturber les commerces voisins. Respect strict des normes de sécurité et délais serrés avant la haute saison."
		},
		{
			slug: 'villa-saly',
			title: 'Villa Bord de Mer',
			category: 'Construction Neuve',
			type: 'Construction neuve',
			location: 'Saly, Petite Côte',
			year: '2022',
			surface: '320 m²',
			duration: '9 mois',
			image: '/images/why-us.jpg',
			images: ['/images/why-us.jpg', '/images/hero-villa.jpg', '/images/image2.jpg'],
			description:
				"Maison de vacances avec accès direct à la plage. Toiture-terrasse, matériaux résistants à la corrosion marine et menuiseries en aluminium laqué. Un havre de paix entre ciel et mer.",
			challenge:
				"Adapter les matériaux et techniques de construction à un environnement marin agressif, tout en créant une architecture ouverte sur l'océan."
		},
		{
			slug: 'ecole-thies',
			title: 'École Privée Excellence',
			category: 'Construction Neuve',
			type: 'Bâtiment scolaire',
			location: 'Thiès',
			year: '2021',
			surface: '1 200 m²',
			duration: '11 mois',
			image: '/images/image3.jpg',
			images: ['/images/image3.jpg', '/images/image4.jpg', '/images/image1.jpg'],
			description:
				"Construction d'un établissement scolaire moderne comprenant 12 salles de classe, un laboratoire, une bibliothèque et une cour de récréation aménagée. Ventilation naturelle et éclairage optimisé.",
			challenge:
				"Livrer un bâtiment fonctionnel et esthétique dans un budget maîtrisé, avec des matériaux durables adaptés à un usage intensif par les élèves."
		},
		{
			slug: 'clinique-mbour',
			title: 'Clinique Santé Plus',
			category: 'Gros Œuvre',
			type: 'Gros œuvre',
			location: 'Mbour',
			year: '2021',
			surface: '800 m²',
			duration: '8 mois',
			image: '/images/image4.jpg',
			images: ['/images/image4.jpg', '/images/image2.jpg', '/images/image3.jpg'],
			description:
				"Réalisation du gros œuvre d'une clinique médicale de 15 chambres, un bloc opératoire et des espaces d'accueil. Structure renforcée pour les équipements médicaux lourds.",
			challenge:
				"Respecter des normes sanitaires strictes dès la phase de gros œuvre, avec une planification minutieuse pour accueillir les installations techniques complexes."
		},
		{
			slug: 'renovation-hotel-saly',
			title: 'Hôtel Les Palmiers',
			category: 'Rénovation',
			type: 'Rénovation hôtelière',
			location: 'Saly',
			year: '2020',
			surface: '2 000 m²',
			duration: '7 mois',
			image: '/images/hero-villa.jpg',
			images: ['/images/hero-villa.jpg', '/images/why-us.jpg', '/images/image1.jpg', '/images/image2.jpg'],
			description:
				"Rénovation complète d'un hôtel de 30 chambres : rafraîchissement des façades, modernisation des chambres, création d'un spa et d'un restaurant panoramique. Un projet qui a redonné vie à un lieu emblématique.",
			challenge:
				"Effectuer une rénovation ambitieuse en maintenant une activité partielle de l'hôtel, tout en respectant des délais serrés avant le début de la saison touristique."
		}
	];

	// Nombre initial de projets affichés (hors projet phare)
	const INITIAL_COUNT = 4;
	let visibleCount = $state(INITIAL_COUNT);

	const filteredProjects = $derived(
		activeCategory === 'Tous les projets'
			? projects
			: projects.filter((p) => p.category === activeCategory)
	);

	const featuredProject = $derived(filteredProjects.find((p) => p.featured) ?? filteredProjects[0]);
	const otherProjects = $derived(filteredProjects.filter((p) => p !== featuredProject));
	const visibleProjects = $derived(otherProjects.slice(0, visibleCount));
	const hasMore = $derived(visibleCount < otherProjects.length);

	function loadMore() {
		visibleCount = Math.min(visibleCount + 4, otherProjects.length);
	}

	// Reset visible count when filter changes
	$effect(() => {
		activeCategory;
		visibleCount = INITIAL_COUNT;
	});

	// Modal state
	let selectedProject = $state<Project | null>(null);
	let activeImageIndex = $state(0);

	function openModal(project: Project) {
		selectedProject = project;
		activeImageIndex = 0;
		document.body.style.overflow = 'hidden';
	}

	function closeModal() {
		selectedProject = null;
		document.body.style.overflow = '';
	}

	function nextImage() {
		if (selectedProject && activeImageIndex < selectedProject.images.length - 1) {
			activeImageIndex++;
		}
	}

	function prevImage() {
		if (activeImageIndex > 0) {
			activeImageIndex--;
		}
	}

	function handleKeydown(e: KeyboardEvent) {
		if (!selectedProject) return;
		if (e.key === 'Escape') closeModal();
		if (e.key === 'ArrowRight') nextImage();
		if (e.key === 'ArrowLeft') prevImage();
	}

	// Scroll to hash on mount
	onMount(() => {
		const hash = window.location.hash.slice(1);
		if (hash) {
			setTimeout(() => {
				const el = document.getElementById(hash);
				if (el) {
					el.scrollIntoView({ behavior: 'smooth', block: 'center' });
					// Flash animation
					el.classList.add('ring-2', 'ring-accent', 'ring-offset-4');
					setTimeout(() => el.classList.remove('ring-2', 'ring-accent', 'ring-offset-4'), 2000);
				}
			}, 300);
		}
	});
</script>

<svelte:window onkeydown={handleKeydown} />

<svelte:head>
	<title>Nos Réalisations | MAKTOUM-BTP - Projets de Construction au Sénégal</title>
	<meta
		name="description"
		content="Découvrez les réalisations de MAKTOUM-BTP : villas, résidences, immeubles et rénovations au Sénégal. Preuves en images de notre savoir-faire en construction à Dakar, Thiès et Saly."
	/>
	<meta
		name="keywords"
		content="réalisations BTP Sénégal, projets construction Dakar, villa Almadies, résidence Thiès, rénovation Diamniadio, portfolio construction"
	/>
</svelte:head>

<Header />

<main>
	<!-- ═══════════════════════════════════════════════════════════════
	     HERO
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden bg-neutral-50 pt-28 pb-16 lg:pt-36 lg:pb-20">
		<div class="pointer-events-none absolute top-20 right-0 h-96 w-96 rounded-full bg-accent/5 blur-3xl"></div>
		<div class="pointer-events-none absolute bottom-0 left-0 h-72 w-72 rounded-full bg-primary-100/30 blur-3xl"></div>

		<div class="mx-auto max-w-7xl px-6">
			<h1 class="mb-6 text-5xl leading-[1.05] font-black tracking-tight text-dark md:text-6xl lg:text-7xl">
				Nos<br />
				Réalisations<br />
				<span class="text-accent">d'Exception</span>
			</h1>
			<p class="max-w-xl text-lg leading-relaxed text-neutral-600 uppercase tracking-wide">
				Découvrez notre expertise à travers une sélection de nos meilleurs projets
				de construction, rénovation et aménagement. L'excellence au service de
				votre vision.
			</p>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     FILTRES
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="border-b border-neutral-200 bg-neutral-50">
		<div class="mx-auto max-w-7xl px-6 pb-8">
			<div class="flex flex-wrap items-center gap-3">
				<span class="text-xs font-semibold tracking-widest text-neutral-400 uppercase">
					Filtrer par :
				</span>
				{#each categories as cat}
					<button
						type="button"
						class="rounded-full px-5 py-2 text-sm font-medium transition-all {activeCategory === cat
							? 'bg-accent text-white shadow-md shadow-accent/30'
							: 'border border-neutral-300 bg-white text-neutral-700 hover:border-accent hover:text-accent'}"
						onclick={() => (activeCategory = cat)}
					>
						{cat}
					</button>
				{/each}
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     PROJET PHARE
	     ═══════════════════════════════════════════════════════════════ -->
	{#if featuredProject}
		<section class="section-padding-lg bg-white" id={featuredProject.slug}>
			<div class="mx-auto max-w-7xl px-6">
				<!-- Méta ligne -->
				<div class="mb-6 flex items-center justify-between">
					<span class="text-xs font-semibold tracking-widest text-neutral-400 uppercase">
						Projet phare
					</span>
					<span class="text-sm font-medium text-neutral-500">
						{featuredProject.year} — {featuredProject.location}
					</span>
				</div>

				<!-- Image principale cliquable -->
				<button
					type="button"
					onclick={() => openModal(featuredProject)}
					class="group relative mb-10 w-full overflow-hidden rounded-2xl text-left"
				>
					<img
						src={featuredProject.image}
						alt={featuredProject.title + ' - MAKTOUM-BTP'}
						class="aspect-[16/9] w-full object-cover transition-transform duration-700 group-hover:scale-105"
						loading="eager"
					/>
					<!-- Overlay info -->
					<div class="absolute inset-x-0 bottom-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent p-8 md:p-12">
						<h2 class="mb-2 text-3xl font-black text-white md:text-5xl">
							{featuredProject.title.toUpperCase()}
						</h2>
						<p class="text-sm font-medium tracking-wide text-white/80 uppercase">
							{featuredProject.type} • {featuredProject.surface}
						</p>
					</div>
					<!-- Hover overlay -->
					<div class="absolute inset-0 flex items-center justify-center bg-dark/0 transition-all duration-300 group-hover:bg-dark/30">
						<span class="translate-y-4 rounded-full bg-white px-6 py-2.5 text-sm font-semibold text-dark opacity-0 shadow-lg transition-all duration-300 group-hover:translate-y-0 group-hover:opacity-100">
							Voir le projet
						</span>
					</div>
				</button>

				<!-- Détails + Avant/Après -->
				<div class="grid items-start gap-10 lg:grid-cols-2">
					<!-- Texte -->
					<div>
						<h3 class="mb-4 text-sm font-bold tracking-widest text-dark uppercase">
							Le Défi
						</h3>
						<p class="mb-6 leading-relaxed text-neutral-600">
							{featuredProject.challenge}
						</p>
						<button
							type="button"
							onclick={() => openModal(featuredProject)}
							class="inline-flex items-center gap-2 text-sm font-bold tracking-widest text-accent uppercase transition-colors hover:text-accent-dark"
						>
							Voir les détails
							<svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M17 8l4 4m0 0l-4 4m4-4H3" />
							</svg>
						</button>
					</div>

					<!-- Avant / Après -->
					{#if featuredProject.imageBefore && featuredProject.imageAfter}
						<div class="grid grid-cols-2 gap-4">
							<div class="relative overflow-hidden rounded-xl">
								<img
									src={featuredProject.imageBefore}
									alt="Avant - {featuredProject.title}"
									class="aspect-[4/3] w-full object-cover"
									loading="lazy"
								/>
								<span class="absolute top-3 left-3 rounded-md bg-neutral-800/80 px-3 py-1 text-xs font-bold text-white uppercase backdrop-blur-sm">
									Avant
								</span>
							</div>
							<div class="relative overflow-hidden rounded-xl">
								<img
									src={featuredProject.imageAfter}
									alt="Après - {featuredProject.title}"
									class="aspect-[4/3] w-full object-cover"
									loading="lazy"
								/>
								<span class="absolute top-3 left-3 rounded-md bg-accent px-3 py-1 text-xs font-bold text-white uppercase">
									Après
								</span>
							</div>
						</div>
					{/if}
				</div>
			</div>
		</section>
	{/if}

	<!-- ═══════════════════════════════════════════════════════════════
	     EXPLOREZ LES AUTRES PROJETS
	     ═══════════════════════════════════════════════════════════════ -->
	{#if otherProjects.length > 0}
		<section class="section-padding-lg bg-neutral-50">
			<div class="mx-auto max-w-7xl px-6">
				<h2 class="mb-14 text-center text-4xl font-black tracking-tight text-dark uppercase md:text-5xl">
					Explorez les<br />autres projets
				</h2>

				<!-- Grille en masonry-like alternance -->
				<div class="grid gap-8 md:grid-cols-2">
					{#each visibleProjects as project, i}
						<div id={project.slug} class="group rounded-2xl transition-all duration-500 {i % 2 === 1 ? 'md:mt-12' : ''}">
							<!-- Image cliquable -->
							<button
								type="button"
								onclick={() => openModal(project)}
								class="relative mb-5 block w-full overflow-hidden rounded-2xl text-left"
							>
								<img
									src={project.image}
									alt={project.title + ' - MAKTOUM-BTP'}
									class="aspect-[4/3] w-full object-cover transition-transform duration-500 group-hover:scale-105"
									loading="lazy"
								/>
								<!-- Overlay au hover -->
								<div class="absolute inset-0 flex items-center justify-center bg-dark/0 transition-all duration-300 group-hover:bg-dark/40">
									<span class="translate-y-4 rounded-full bg-white px-6 py-2.5 text-sm font-semibold text-dark opacity-0 transition-all duration-300 group-hover:translate-y-0 group-hover:opacity-100">
										Voir le projet
									</span>
								</div>
							</button>

							<!-- Infos -->
							<div class="flex items-start justify-between gap-4">
								<div>
									<h3 class="text-xl font-black tracking-tight text-dark uppercase">
										{project.title}
									</h3>
									<p class="text-sm font-medium tracking-wide text-neutral-500 uppercase">
										{project.type}
									</p>
								</div>
								<div class="text-right">
									<p class="text-xs font-medium text-neutral-400">{project.location}</p>
									<p class="text-xs font-medium text-neutral-400">{project.year}</p>
								</div>
							</div>
						</div>
					{/each}
				</div>

				<!-- Bouton charger plus -->
				{#if hasMore}
					<div class="mt-16 text-center">
						<button
							type="button"
							onclick={loadMore}
							class="rounded-full border-2 border-dark px-10 py-3.5 text-sm font-bold tracking-widest text-dark uppercase transition-all hover:bg-dark hover:text-white"
						>
							Charger plus de projets
						</button>
					</div>
				{/if}
			</div>
		</section>
	{/if}

	<!-- ═══════════════════════════════════════════════════════════════
	     CHIFFRES
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="bg-dark py-16">
		<div class="mx-auto grid max-w-7xl grid-cols-2 gap-8 px-6 md:grid-cols-4">
			<div class="text-center">
				<p class="text-4xl font-black text-accent md:text-5xl">250+</p>
				<p class="mt-2 text-sm text-neutral-400">Projets livrés</p>
			</div>
			<div class="text-center">
				<p class="text-4xl font-black text-accent md:text-5xl">15+</p>
				<p class="mt-2 text-sm text-neutral-400">Années d'expérience</p>
			</div>
			<div class="text-center">
				<p class="text-4xl font-black text-accent md:text-5xl">98%</p>
				<p class="mt-2 text-sm text-neutral-400">Clients satisfaits</p>
			</div>
			<div class="text-center">
				<p class="text-4xl font-black text-accent md:text-5xl">5</p>
				<p class="mt-2 text-sm text-neutral-400">Régions couvertes</p>
			</div>
		</div>
	</section>

	<!-- ═══════════════════════════════════════════════════════════════
	     CTA
	     ═══════════════════════════════════════════════════════════════ -->
	<section class="relative overflow-hidden py-20">
		<div class="absolute inset-0 bg-gradient-to-r from-accent via-accent-dark to-primary-900"></div>
		<div class="absolute inset-0 bg-[url('data:image/svg+xml,%3Csvg%20width%3D%2260%22%20height%3D%2260%22%20viewBox%3D%220%200%2060%2060%22%20xmlns%3D%22http%3A//www.w3.org/2000/svg%22%3E%3Cg%20fill%3D%22none%22%20fill-rule%3D%22evenodd%22%3E%3Cg%20fill%3D%22%23ffffff%22%20fill-opacity%3D%220.05%22%3E%3Cpath%20d%3D%22M36%2034v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6%2034v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6%204V0H4v4H0v2h4v4h2V6h4V4H6z%22/%3E%3C/g%3E%3C/g%3E%3C/svg%3E')] opacity-30"></div>
		<div class="relative mx-auto max-w-3xl px-6 text-center">
			<h2 class="mb-4 text-3xl font-black text-white md:text-4xl">
				Votre projet mérite la même excellence
			</h2>
			<p class="mb-8 text-lg text-white/80">
				Chaque réalisation présentée ici a commencé par une simple conversation.
				Parlons de la vôtre.
			</p>
			<div class="flex flex-wrap justify-center gap-4">
				<a
					href="/devis"
					class="inline-flex items-center gap-2 rounded-full bg-white px-8 py-3.5 text-base font-semibold text-accent shadow-lg transition-all hover:shadow-xl"
				>
					Demander un devis gratuit
				</a>
				<a
					href="https://wa.me/221777424556"
					target="_blank"
					rel="noopener noreferrer"
					class="inline-flex items-center gap-2 rounded-full border-2 border-white px-8 py-3.5 text-base font-semibold text-white transition-all hover:bg-white hover:text-accent"
				>
					<svg class="h-5 w-5" fill="currentColor" viewBox="0 0 24 24">
						<path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
					</svg>
					Nous contacter
				</a>
			</div>
		</div>
	</section>
	<!-- ═══════════════════════════════════════════════════════════════
	     MODAL GALERIE PROJET
	     ═══════════════════════════════════════════════════════════════ -->
	{#if selectedProject}
		<!-- Backdrop -->
		<!-- svelte-ignore a11y_no_static_element_interactions -->
		<div
			class="fixed inset-0 z-50 flex items-center justify-center bg-black/80 backdrop-blur-sm"
			onclick={closeModal}
			onkeydown={(e) => e.key === 'Escape' && closeModal()}
		>
			<!-- Modal -->
			<!-- svelte-ignore a11y_no_static_element_interactions -->
			<div
				class="relative mx-4 max-h-[90vh] w-full max-w-5xl overflow-y-auto rounded-2xl bg-white shadow-2xl"
				onclick={(e) => e.stopPropagation()}
				onkeydown={(e) => e.stopPropagation()}
			>
				<!-- Bouton fermer -->
				<button
					type="button"
					onclick={closeModal}
					class="absolute top-4 right-4 z-10 rounded-full bg-white/90 p-2 shadow-md transition-colors hover:bg-neutral-100"
					aria-label="Fermer"
				>
					<svg class="h-5 w-5 text-neutral-700" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
						<path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
					</svg>
				</button>

				<!-- Image principale avec navigation -->
				<div class="relative bg-neutral-100">
					<img
						src={selectedProject.images[activeImageIndex]}
						alt="{selectedProject.title} - Photo {activeImageIndex + 1}"
						class="aspect-[16/9] w-full object-cover"
					/>

					<!-- Navigation images -->
					{#if selectedProject.images.length > 1}
						<button
							type="button"
							onclick={(e) => { e.stopPropagation(); prevImage(); }}
							disabled={activeImageIndex === 0}
							class="absolute left-3 top-1/2 -translate-y-1/2 rounded-full bg-white/90 p-2.5 shadow-md transition-all hover:bg-white disabled:opacity-30 disabled:cursor-not-allowed"
							aria-label="Image précédente"
						>
							<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M15.75 19.5L8.25 12l7.5-7.5" />
							</svg>
						</button>
						<button
							type="button"
							onclick={(e) => { e.stopPropagation(); nextImage(); }}
							disabled={activeImageIndex === selectedProject.images.length - 1}
							class="absolute right-3 top-1/2 -translate-y-1/2 rounded-full bg-white/90 p-2.5 shadow-md transition-all hover:bg-white disabled:opacity-30 disabled:cursor-not-allowed"
							aria-label="Image suivante"
						>
							<svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
								<path stroke-linecap="round" stroke-linejoin="round" d="M8.25 4.5l7.5 7.5-7.5 7.5" />
							</svg>
						</button>

						<!-- Compteur -->
						<span class="absolute bottom-3 right-3 rounded-full bg-black/60 px-3 py-1 text-xs font-medium text-white">
							{activeImageIndex + 1} / {selectedProject.images.length}
						</span>
					{/if}
				</div>

				<!-- Miniatures -->
				{#if selectedProject.images.length > 1}
					<div class="flex gap-2 overflow-x-auto bg-neutral-50 p-4">
						{#each selectedProject.images as img, i}
							<button
								type="button"
								onclick={() => activeImageIndex = i}
								class="h-16 w-24 flex-shrink-0 overflow-hidden rounded-lg transition-all {i === activeImageIndex ? 'ring-2 ring-accent ring-offset-2' : 'opacity-60 hover:opacity-100'}"
							>
								<img src={img} alt="Miniature {i + 1}" class="h-full w-full object-cover" />
							</button>
						{/each}
					</div>
				{/if}

				<!-- Détails du projet -->
				<div class="p-8">
					<!-- En-tête -->
					<div class="mb-6 flex flex-wrap items-start justify-between gap-4">
						<div>
							<h2 class="text-2xl font-black text-dark md:text-3xl">{selectedProject.title}</h2>
							<p class="mt-1 text-sm font-medium tracking-wide text-accent uppercase">{selectedProject.type}</p>
						</div>
						<span class="rounded-full bg-accent/10 px-4 py-1.5 text-sm font-semibold text-accent">
							{selectedProject.year}
						</span>
					</div>

					<!-- Métadonnées -->
					<div class="mb-6 grid grid-cols-2 gap-4 md:grid-cols-4">
						<div class="rounded-xl bg-neutral-50 p-4">
							<p class="text-xs font-medium text-neutral-400 uppercase">Lieu</p>
							<p class="mt-1 text-sm font-bold text-dark">{selectedProject.location}</p>
						</div>
						<div class="rounded-xl bg-neutral-50 p-4">
							<p class="text-xs font-medium text-neutral-400 uppercase">Surface</p>
							<p class="mt-1 text-sm font-bold text-dark">{selectedProject.surface}</p>
						</div>
						<div class="rounded-xl bg-neutral-50 p-4">
							<p class="text-xs font-medium text-neutral-400 uppercase">Durée</p>
							<p class="mt-1 text-sm font-bold text-dark">{selectedProject.duration}</p>
						</div>
						<div class="rounded-xl bg-neutral-50 p-4">
							<p class="text-xs font-medium text-neutral-400 uppercase">Catégorie</p>
							<p class="mt-1 text-sm font-bold text-dark">{selectedProject.category}</p>
						</div>
					</div>

					<!-- Description -->
					<div class="mb-6">
						<h3 class="mb-2 text-sm font-bold tracking-widest text-dark uppercase">Description</h3>
						<p class="leading-relaxed text-neutral-600">{selectedProject.description}</p>
					</div>

					<!-- Défi -->
					{#if selectedProject.challenge}
						<div class="mb-6">
							<h3 class="mb-2 text-sm font-bold tracking-widest text-dark uppercase">Le Défi</h3>
							<p class="leading-relaxed text-neutral-600">{selectedProject.challenge}</p>
						</div>
					{/if}

					<!-- CTA -->
					<div class="flex flex-wrap gap-3 border-t border-neutral-100 pt-6">
						<a
							href="/devis"
							class="inline-flex items-center gap-2 rounded-full bg-accent px-6 py-2.5 text-sm font-semibold text-white transition-all hover:bg-accent-dark"
						>
							Un projet similaire ? Demander un devis
						</a>
						<a
							href="https://wa.me/221777424556"
							target="_blank"
							rel="noopener noreferrer"
							class="inline-flex items-center gap-2 rounded-full border border-neutral-300 px-6 py-2.5 text-sm font-semibold text-dark transition-all hover:border-accent hover:text-accent"
						>
							<svg class="h-4 w-4" fill="currentColor" viewBox="0 0 24 24">
								<path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
							</svg>
							Nous contacter
						</a>
					</div>
				</div>
			</div>
		</div>
	{/if}
</main>

<Footer />
