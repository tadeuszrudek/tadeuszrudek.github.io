---
title: "About"
layout: gridlay
description: "Tadeusz J. Rudek, PhD: sociologist and STS scholar at the Institute of Sociology, Jagiellonian University. Education, grants, awards and research fellowships (Harvard, King's College London, ETH Zurich)."
permalink: /about/
---

# About
{: .page-title}

<div class="section-card">
<div class="pi-card">
<img src="{{ site.url }}{{ site.baseurl }}/images/{{ site.photo }}" class="pi-photo" alt="{{ site.name }}" loading="lazy">
<div>
<h3 class="pi-name">{{ site.name }}</h3>
<p style="font-style: italic; color: var(--text-secondary);">{{ site.title }}, {{ site.institution }}</p>
<div class="pi-links">
{% if site.email %}<a href="mailto:{{ site.email }}" class="icon-link" title="Email"><i class="fa-solid fa-envelope"></i></a>{% endif %}
{% if site.links.cv and site.links.cv != "" %}<a href="{{ site.url }}{{ site.baseurl }}/{{ site.links.cv }}" class="icon-link" title="CV"><i class="ai ai-cv"></i></a>{% endif %}
{% if site.links.google_scholar and site.links.google_scholar != "" %}<a href="{{ site.links.google_scholar }}" class="icon-link" title="Google Scholar"><i class="ai ai-google-scholar"></i></a>{% endif %}
{% if site.links.github and site.links.github != "" %}<a href="{{ site.links.github }}" class="icon-link" title="GitHub"><i class="fa-brands fa-github"></i></a>{% endif %}
{% if site.links.researchgate and site.links.researchgate != "" %}<a href="{{ site.links.researchgate }}" class="icon-link" title="ResearchGate"><i class="ai ai-researchgate"></i></a>{% endif %}
</div>
{% if site.data.pi[0].education %}
<ul style="margin-top: var(--space-4);">
{% for education in site.data.pi[0].education %}
<li>{{ education | replace: "-","&#8211;" }}</li>
{% endfor %}
</ul>
{% endif %}
</div>
</div>
</div>

<div class="section-card">
<h3>At a glance</h3>
<ul>
<li><strong>Tadeusz Józef Rudek</strong> (Tadeusz J. Rudek, PhD) is a sociologist and Science and Technology Studies (STS) scholar, Assistant Professor at the Institute of Sociology, Jagiellonian University in Kraków, Poland.</li>
<li>He received his PhD in sociological sciences with distinction from the Jagiellonian University in 2024, and has held research fellowships at Harvard University (STS Program), King's College London and ETH Zurich. He is a recipient of the Polish Minister of Science Scholarship for Outstanding Young Scientists.</li>
<li>His research focuses on sociotechnical imaginaries, energy transitions and decarbonisation, maritime and coastal futures (Sea Societies, the Baltic Sea), and public health controversies such as vaccine hesitancy.</li>
<li>He leads the <strong>Capturing Invisible LAB</strong> at the Jagiellonian University and co-organises the CI LAB Seminars series with Oliwia Mandrela.</li>
<li>He is Principal Investigator (WP5 &amp; WP6 leader) in the Horizon Europe project <strong>PANTHEON</strong> on pathways to carbon neutrality in Europe and China, and a researcher in FAMOS (floating archipelagos), NEEDS Repowered and gEneSys; earlier, in VAX-TRUST (Horizon 2020).</li>
<li>He serves on the boards of ISA Research Committee RC24 and ESA Research Network RN12 "Environment and Society", and reviews for journals including <em>Social Studies of Science</em>, <em>Science, Technology, &amp; Human Values</em> and <em>Energy Research &amp; Social Science</em>.</li>
<li>ORCID: <a href="https://orcid.org/0000-0002-8498-614X">0000-0002-8498-614X</a> · Contact: <a href="mailto:{{ site.email }}">{{ site.email }}</a></li>
</ul>
</div>

{% if site.data.grants %}
<div class="section-card">
<h3>Grants</h3>
<ul>
{% for grant in site.data.grants %}
<li>{{ grant.name }}</li>
{% endfor %}
</ul>
</div>
{% endif %}

{% if site.data.awards %}
<div class="section-card">
<h3>Awards</h3>
<ul>
{% for award in site.data.awards %}
<li>{{ award.name | replace: "-","&#8211;" }}</li>
{% endfor %}
</ul>
</div>
{% endif %}

<div class="section-card">
<h3>Research Networks</h3>
<ul>
<li><a href="https://www.isa-sociology.org/en/research-networks/research-committees/rc24-environment-and-society/" target="_blank">International Sociological Association, RC24 Environment and Society</a></li>
<li><a href="https://www.europeansociology.org/research-networks/rn12-environment-society" target="_blank">European Sociological Association, RN12 Environment and Society</a> — Member of the Board</li>
<li><a href="https://4sonline.org" target="_blank">Society for Social Studies of Science (4S)</a></li>
<li><a href="https://www.tsatw.org.tw" target="_blank">Taiwanese Sociological Association</a></li>
</ul>
</div>

<div class="section-card">
<h3>University Service</h3>
<ul>
<li>Representative of Assistant Professors, Faculty Council (Rada Wydziału), Faculty of Philosophy, Jagiellonian University — elected 2026</li>
</ul>
</div>

{% if site.data.people %}
<div class="section-card">
<h3>Students and Mentoring</h3>
<ul>
{% for student in site.data.people %}
<li>{{ student.name }}, {{ student.location }} ({{ student.degree }}, {{ student.year }})</li>
{% endfor %}
</ul>
</div>
{% endif %}

{% if site.data.funders %}
<div class="section-card">
<h4>Sponsors</h4>
<div class="sponsor-logos" style="display: flex; flex-wrap: wrap; align-items: center; justify-content: center; gap: var(--space-6);">
{% for funder in site.data.funders %}
<a href="{{ funder.url }}" target="_blank"><img src="{{ site.url }}{{ site.baseurl }}/images/{{ funder.image }}" alt="Funder logo" style="max-height: 80px; max-width: 200px; border-radius: 0;" loading="lazy"></a>
{% endfor %}
</div>
</div>
{% endif %}