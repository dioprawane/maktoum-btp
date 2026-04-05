<script lang="ts">
	let mobileMenuOpen = $state(false);
	let scrolled = $state(false);

	const navLinks = [
		{ href: '/', label: 'Accueil' },
		{ href: '/a-propos', label: 'À propos' },
		{ href: '/services', label: 'Services' },
		{ href: '/realisations', label: 'Réalisations' },
		{ href: '/contact', label: 'Contact' }
	];

	function handleScroll() {
		scrolled = window.scrollY > 50;
	}
</script>

<svelte:window onscroll={handleScroll} />

<header
	class="fixed top-0 z-50 w-full transition-all duration-300 {scrolled
		? 'bg-white shadow-lg'
		: 'bg-white/95 shadow-sm backdrop-blur-sm'}"
>
	<nav class="mx-auto flex max-w-7xl items-center justify-between px-6 py-4">
		<!-- Logo -->
		<a href="/" class="flex items-center gap-2">
			<img
				src="/images/logo.jpg"
				alt="MAKTOUM-BTP"
				class="h-10 w-auto rounded-lg"
			/>
			<span class="text-xl font-extrabold tracking-tight text-dark">
				MAKTOUM-<span class="text-accent">BTP</span>
			</span>
		</a>

		<!-- Desktop Nav -->
		<div class="hidden items-center gap-8 lg:flex">
			{#each navLinks as link}
				<a
					href={link.href}
					class="text-sm font-medium text-neutral-600 transition-colors hover:text-accent"
				>
					{link.label}
				</a>
			{/each}
		</div>

		<!-- Desktop Actions -->
		<div class="hidden items-center gap-4 lg:flex">
			<a href="tel:+221777424556" class="flex items-center gap-2 text-sm font-medium text-dark">
				<svg class="h-4 w-4 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
					<path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" />
				</svg>
				77 742 45 56
			</a>
			<a
				href="/devis"
				class="rounded-full bg-accent px-6 py-2.5 text-sm font-semibold text-white transition-all hover:bg-accent-dark hover:shadow-lg"
			>
				Demander un devis
			</a>
		</div>

		<!-- Mobile Toggle -->
		<button
			class="lg:hidden"
			onclick={() => (mobileMenuOpen = !mobileMenuOpen)}
			aria-label="Menu"
		>
			<svg class="h-6 w-6 text-dark" fill="none" viewBox="0 0 24 24" stroke="currentColor">
				{#if mobileMenuOpen}
					<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
				{:else}
					<path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
				{/if}
			</svg>
		</button>
	</nav>

	<!-- Mobile Menu -->
	{#if mobileMenuOpen}
		<div class="border-t bg-white px-6 py-4 lg:hidden">
			{#each navLinks as link}
				<a
					href={link.href}
					class="block py-3 text-neutral-700 hover:text-accent"
					onclick={() => (mobileMenuOpen = false)}
				>
					{link.label}
				</a>
			{/each}
			<a href="tel:+221777424556" class="mt-2 flex items-center gap-2 py-3 font-medium text-dark">
				<svg class="h-4 w-4 text-accent" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path stroke-linecap="round" stroke-linejoin="round" d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" /></svg>
				77 742 45 56
			</a>
			<a
				href="/devis"
				class="mt-2 block rounded-full bg-accent px-5 py-2.5 text-center text-sm font-semibold text-white"
				onclick={() => (mobileMenuOpen = false)}
			>
				Demander un devis
			</a>
		</div>
	{/if}
</header>
