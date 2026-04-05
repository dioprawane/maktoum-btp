<script lang="ts">
	import {
		Header,
		Hero,
		TrustedBy,
		Services,
		Realisations,
		WhyUs,
		Testimonials,
		CtaBanner,
		Footer
	} from '$lib';
</script>

<svelte:head>
	<title>MAKTOUM-BTP | Construction & BTP au Sénégal - Dakar, Thiès</title>
	<meta
		name="description"
		content="MAKTOUM-BTP, entreprise de construction et BTP au Sénégal. Construction, rénovation, études techniques et fourniture de matériaux à Dakar et Thiès. Devis gratuit."
	/>
	<meta name="keywords" content="construction Sénégal, BTP Dakar, devis construction, rénovation Dakar, entreprise BTP Thiès, MAKTOUM-BTP" />
</svelte:head>

<Header />

<main>
	<Hero />
	<TrustedBy />
	<Services />
	<Realisations />
	<WhyUs />
	<Testimonials />
	<CtaBanner />
</main>

<Footer />
