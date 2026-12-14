Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292317;
	b=OYT2Or6/Jc2L++7RzjN0xKm9EsjeYgz9cBmqoeidGNTfcJhZC3aKmGVvDvMhYLBh3HVm
	 A3iwu9I/vPVg/yGJTMek/TJpBGz9+0eeXS5GvjweZAvd0XrOxdrNs053XJiwM1LbVla+9
	 0sh7cmKI6fHRg14IwfzmpSrSDJJmgy3kiIYIZnwo7YPXBCFQKcJTnT4JibiVrSo/6DQ0N
	 vTZHyyjNiueLXbaBgzfz7tSx3DD2MrFc+PuU0wMd7Y44DytWJP62kQVKNm/bZR11z7HC0
	 7ojq/8HS8iiTyQsOztVyP3GKAu+sRLYahbZRVph2nRsFAHDSo8iXriG/6XnrIY9og6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292317;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=;
	b=s7z41W6qoEH+gqz0vQw+ECSNMxubV5XrfKrb0zS4JKNyLIDslPcU9EiNcs9J4Bb4UGtq
	 btvXH8brnQA4sXOLuckhB2DmSqwOUfr2ROXYADyUQiGBhbFa5w8TvRbVk08psklTf8f++
	 /sxRm63bc45L392l40qzW/zRPTzKTncwTh+3ijGgN1XNZbXlJS/k0OUrBtG8QwYQMJMFR
	 Qq+z3k6Xa0RmVJQUfyVIK/LSQ9mjHOicmc4nZFvkPEfxunIJfk1kMx3AZnPyjOPD2Y+dT
	 abQ9zdFvBlab0vNY76KLdxPUwmgMlv5qjEweZ2MtPadWAfnGbTcdwr77on0UL11Yeug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=FzKEQoJE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SXRrDV2v;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BC3606A321
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 23:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7BC3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=FzKEQoJE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SXRrDV2v
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 458F91304E92
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 18:51:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 18:51:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797292314;
	 x=1797299514; bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=; b=
	FzKEQoJEynbjlG0bq9otD/MQraeDF4U0ttBJ/1ZEO5o/zrfCKeq4rxXdbCPfZD1V
	loFsTCia7m4XF+uWYh+JW8++M4iCBWlZzOwUAMZuqA8TUNB4yQ/GJ0sr4NObSfn7
	uzTwvNAo1DnNUk9zLHqolDN7wbP0o5gIZbAqeERCWbOBAvNbuXHsSH/s9FJaWYLu
	1gbAFgUZ+033oELnoUlAiS615NRF18nJXO4SG7veQXUFoqqTNf2MPsubqcr2CNch
	gxNnjKw7bhfwL/AA/O2ZL7veiBlDifn4jToCqBcD/oPcXAu388ajyv0wYqKdWB+y
	uGrtbFrKucPsdqjiHfl8DA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797292314; x=
	1797299514; bh=ifX9ubVAhvL2qQmPoy77vmTCjqgtKn07igk8exhiAlk=; b=S
	XRrDV2vz3BR/llFKeIfBnQ23UvaV1F74QBP9Pdxnl1Duqa3WHNHyKUtot01KrYti
	AlCqSRTcsD2kDD9XpDVJ+L7NRKPnUiaehzlAuBhwFd5GybCu8hAAfNApgnlSSPZj
	m6wys8Si/YXlg8u/WMk4BvlK+hMqzbH03K9utcGbnLS7RFxa4hXy8RLoeno2EuZM
	oLU5ZzBgm+3apJMGMtpNCyHsA9vkN7iVIVkTI0QuJegVD3PLHAMGFqGq7i5Rq3mh
	ccyk35+cUKXI+P94Ht+S7d08O2V6k6p8/oD3/wJ2t5uHtNzyG49iW+nI+tVdnffB
	Msjtn9sbUBWaRvMGon5dg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797292314; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:P1mJ+NUEld4wBY05d4NdfyiO+ycZJuD2+Fv1iPHQLERo5Sg
	ziS+HJvDE6b+aURt8nM7XwYi8XWe0nJO1TjIQD5J9seWp9lYCzJhW9WMaij7wtbt
	NLV7EGBNMk32oCHhSB36lr2W+U5X36ucRhXJ9CSNBMed9ifSFCqhBbiPMLB/GnPs
	DZDO0cQG3AuG4hdZtdFYpqRvCgfJfsVyvZp/D0GrQ6ie5ikuJZv3a5H3PgWiu+mS
	IE5fdl+o9UTqxRlc1DA/KKqMpOkndjsYfnVHHO0gtCap9hyc9ZIytnC3bSnRvjd8
	9u2ypFZjiWbR+isz9yWxgnzt9R+OOq9hE56Wl8w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+zCTrKbbg2CUSy0tg6nAG7L6lSpzBomaPvnQHaqIdDE=:uf+mhBWxWjTCWozdEyKGIzjPTPkVbkGzjSiMorMhPjo=;
X-ME-Sender: <xms:GoEga48EINBuRn2O4PPOCwfw7waFMlwgqINcPD7MUXIpPr9mIC8yQg>
    <xme:GoEga36waVoS4T9svywNv2pLrUx2tcAisRHVFcDfkQxobUZoIgZNKCFtL9HknpAEd
    aUYIo52hKQbTdXzkIdidmoVoWOc0vGr4xRn3HT_FnIRhST7c6kmcg>
X-ME-Received: <xmr:GoEgayZQGBRzoVhv0RevaUIafBcn5jx_NoTBAQgf7QXaKYO7O3QcHzDepTo_WQ>
X-ME-Proxy-Cause: dmFkZTFP4QrNLD89jV+XBh/i6KtufxS4rVABawrmzsp61bgiuTVqXlLwPHISR2X2u0wCbA
    F0v+SvEzHaT1wTYjLOGbijNIwSqlzdP0JDTTPsuvPXx91h/4dx1NNaLXtFIVX+Zo2AI5Ld
    VEpSLzBvnGdFyT5qF0zk7EMLpjdv4Ax55mmTHK2Q2UzTGJpXCKQN+sIrPtQVqmAGl0BXzO
    1L/DMshqm805euBC8aJvA3dDDzoWZ9HupoNZxfpitClimBAlI23WJK5LDSgtgSXyN3dTzY
    ON3tagwoDiamBNkDd3PZBm0gNWmTi8+rmfqsRGRYPIdCNNkbM+bNNWkyVwAsB9yuwaTEoi
    +JGkJnxOCMUglO3tU7q0zsYFhSktImZyP9zSFayw/KXZ7wjj6RddppSoLjNYe8ot0RDIj4
    TLS+qSfPLq4cDp5W3gJjQ67/NAjUjsYr8+LGLS0xQjCY7KLmFgBW14wJo9pQIY+uzr6tSc
    B28RhFDsgIQLhsEILnu/twD20/UkE4lQRIvM/6cUEPPYIZZl5BBNAH54CMg8xKPFb/9y8j
    BMW9DJhv8MGKca4dE5FWQ1KnMbJO16LS6vqCgmpvPrUjyh4uPw/e/d5NLmhKxoFGRfPMZR
    7d0JlXE/b1AhzrkijkLdM41I1l9Qw2lnUFf/iRPpHS5jFA14AlsTnCm5dNRQ
X-ME-Proxy: <xmx:GoEgaxKu5lca48aGqAlt-K8ECRBeqlnA5bizKG5wos9POwVGbqnFNw>
    <xmx:GoEga1jJYsIPKKhTd1--hUbpxiHkeruH7FhXKCMrvgOFlt-864RE2A>
    <xmx:GoEga1wAo27vjrnaJfv3MontH9pGHEpcJ9uDgK9mHyKr1hlK8jmx7g>
    <xmx:GoEga32g90mNLuJLs1X6NBjQtUZkZv9Noaz2FoosAkIgrP4aQTtL2A>
    <xmx:GoEga9DGSFcTZHpKM2iaeT-ZZBCeV8To9tIEPEz2-vvWb-uZ2DGgqQhG>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:51:51 -0500 (EST)
Date: Mon, 14 Dec 2026 16:51:38 -0700
From: Alex Williamson <alex@shazbot.org>
To: "Danilo Krummrich" <dakr@kernel.org>
Cc: "Simon Song" <xinmengs@nvidia.com>, <acourbot@nvidia.com>,
 <kvm@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <nova-gpu@lists.linux.dev>, <linux-pci@vger.kernel.org>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <zhiw@nvidia.com>,
 <boqun@kernel.org>, <daniel.almeida@collabora.com>, <tamird@kernel.org>,
 <work@onurozkan.dev>, <jgg@ziepe.ca>, <bhelgaas@google.com>,
 <kwilczynski@kernel.org>, <dri-devel@lists.freedesktop.org>,
 <peter@colberg.org>, "Liam R. Howlett" <liam@infradead.org>,
 <linux-mm@kvack.org>, "Lorenzo Stoakes" <ljs@kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v6 6/7] rust: vfio: add PCI variant driver abstractions
Message-ID: <20261214165138.1eea88e0@shazbot.org>
In-Reply-To: <DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
	<20261210154611.2648364-7-xinmengs@nvidia.com>
	<DNHFDFAPNFQ3.A06BYZA8L3S4@kernel.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 00:01:22 +0100
"Danilo Krummrich" <dakr@kernel.org> wrote:

> On Thu Dec 10, 2026 at 4:46 PM CET, Simon Song wrote:
> > +impl<'a, T: Operations> Registration<'a, T> {
> > +    /// Allocate a VFIO PCI device for `pdev` and register it with its callback data.
> > +    ///
> > +    /// Initialization fails with [`EINVAL`] if the PCI driver bound to `pdev` does not manage
> > +    /// DMA ownership, or if it provides an SR-IOV configuration callback, which this abstraction
> > +    /// does not support.
> > +    ///
> > +    /// # Safety
> > +    ///
> > +    /// The returned initializer must be run with `pdev`'s device lock held on the current  
> 
> We can avoid this safety requirement, see below.
> 
> > +    /// thread. If initialization succeeds, the `Registration` must remain in the bus device
> > +    /// private data of the driver bound to `pdev` and be dropped with that lock held, during
> > +    /// unbind or probe failure. It must not be leaked. Discarding the initializer without
> > +    /// running it is permitted.  
> 
> Please drop " Discarding the initializer without running it is permitted.", it
> is not a safety requirement.
> 
> > +    pub unsafe fn new<E>(
> > +        pdev: &'a pci::Device<device::Core<'_>>,  
> 
> If we name this lifetime we can use it to constrain the initializer.
> 
> > +        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> > +    ) -> impl PinInit<Self, Error>
> > +    where
> > +        Error: From<E>,
> > +    {
> > +        // Capture the bound reference without retaining `Core`'s callback brand. Running the
> > +        // initializer still requires the lock stated in the safety contract.
> > +        let pdev: &'a pci::Device<device::Bound> = pdev;  
> 
> This is not needed, as we can capture the pci::Device<Core<'_>> in the
> initializer.
> 
> With the diff below applied, this looks good to me!
> 
> diff --git a/rust/kernel/vfio/pci.rs b/rust/kernel/vfio/pci.rs
> index 9da50b191a83..1915a482a3d2 100644
> --- a/rust/kernel/vfio/pci.rs
> +++ b/rust/kernel/vfio/pci.rs
> @@ -853,22 +853,17 @@ impl<'a, T: Operations> Registration<'a, T> {
>      ///
>      /// # Safety
>      ///
> -    /// The returned initializer must be run with `pdev`'s device lock held on the current
> -    /// thread. If initialization succeeds, the `Registration` must remain in the bus device
> -    /// private data of the driver bound to `pdev` and be dropped with that lock held, during
> -    /// unbind or probe failure. It must not be leaked. Discarding the initializer without
> -    /// running it is permitted.
> -    pub unsafe fn new<E>(
> -        pdev: &'a pci::Device<device::Core<'_>>,
> -        reg_data: impl PinInit<T::RegistrationData<'a>, E>,
> -    ) -> impl PinInit<Self, Error>
> +    /// If initialization succeeds, the `Registration` must remain in the bus device private data of
> +    /// the driver bound to `pdev` and be dropped with that lock held, during unbind or probe
> +    /// failure. It must not be leaked.
> +    pub unsafe fn new<'core, E, I>(
> +        pdev: &'a pci::Device<device::Core<'core>>,
> +        reg_data: I,
> +    ) -> impl PinInit<Self, Error> + use<'a, 'core, E, I, T>
>      where
> +        I: PinInit<T::RegistrationData<'a>, E>,
>          Error: From<E>,
>      {
> -        // Capture the bound reference without retaining `Core`'s callback brand. Running the
> -        // initializer still requires the lock stated in the safety contract.
> -        let pdev: &'a pci::Device<device::Bound> = pdev;
> -
>          try_pin_init!(Self {
>              dev: {
>                  if !pdev.driver_has_managed_dma() || pdev.driver_has_sriov_configure() {

Preemptive for v7 with these changes:

Acked-by: Alex Williamson <alex@shazbot.org>
