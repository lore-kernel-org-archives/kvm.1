Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502666;
	b=4OEVDfBjZHryofYTOv8L0NBmyVQ3SZfo5tb2Tot9uIJWMVT2UUQS2LhP9PA7R/f0VnMo
	 OWYHO/qOVNFNPXYsZ0NkC4EeJtPy0QKZ3B3t3u70FkQCVLHN7bv2Fy9KAvOvjl1n7AV5D
	 cNUappMBoynZwkhfdPqVP1zk5ScwfQRB0uhddZO75t5sRTETefoSrsNgifDW7LIE2dJxx
	 75NLkANXTcYuV5Q8u1qUv+jWntbTgBIs2gVrjb0ML7CczixvYOteJq/STAfRtCg/VRHTO
	 AilNpAlQEkydTRY9mIAF4NdcsoJWBg9+7IeB3B3TN+IT4/68cKnGHRu+bicSPnItpDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502666;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DuGOFWV8jSgSOWqWLUVr1FeefJL/yA0cJTXEgPnZkoc=;
	b=J7FSPTF/WEHWIKP5twPTIx3QaL4WY6QExU/w9KwNj49xS6Y6ngTnMktAJL9MaAxgVCnT
	 kF/ENJ6jCuA8xk5ZIY9Hxq7VRQerm+yAxwoRf/bfs4Ud6MxtV7fHxxsWmh0ol0QOuyxdu
	 pVrKJi90Nnl8Imaw6yZbavNcQfOqcuXt45fhgFE7mpk5WwxJzBlSsri6g/991zwtSdLKH
	 UaXc6XWDEOlqZeuZn51iq1Mv6upm4MgUcdY4CXWt1fMzNBItWY3fi0zIxpOsXpBvC+JBI
	 HjJdH3S6x/gaEHiVGO0XAYxHhbCzmSebRypjJiBYUMHAFztKsBrXuHvLEZMR3Z/OX5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQTETBmb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB67606A31F;
	Tue, 29 Dec 2026 00:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UQTETBmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B92451F000DB;
	Tue, 29 Dec 2026 00:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502666;
	bh=DuGOFWV8jSgSOWqWLUVr1FeefJL/yA0cJTXEgPnZkoc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UQTETBmbaGclVp/6RW6P9y5IlcHkzwj81Aey1/bkWwN7UxsnE748R9jex35gJPiKK
	 c5c3EqDdq5/IvGhdA89m/0kMU5zEKHeh9fppUdYXLHnTNJdAlB5FFKBUzxA13okNlH
	 2fuu95wjdXBxq6kHPieZbhAbAXKyaCF5sNARih/sxrot2H6q1TG4rryKg+JoUSUKD4
	 JDOJKAomJSyeojPE6fJa7vqJ14/r4C+cJWaj5kpFpG7tnokMk/4ONk908tts+Xb2k/
	 Xyw8hzYLm8qwbwaWuEQJxN0o9vsT0Sqg0IbyErnBdiyfXD4pYeeZBsdyhl8juVt5n7
	 rTRQkUlhVHT1g==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id E0146198003A;
	Mon, 28 Dec 2026 19:04:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 28 Dec 2026 19:04:23 -0500
X-ME-Sender: <xms:A_kya7GMIkU9dvqVZvQoo7hTozV2n4ZTbububFtbiwnyBWO5uO0apA>
    <xme:A_kya0iZ7Y0487djPxXyoSZw0F-C2P84dyPmPF66Qpl5dKIrHiP6p7IyvHehx3VEJ
    cB3dRPSYAjNGZIHyhAvOu7cYBdGQq2oddGQaEH6-8dOFv1IVlLUBx8>
X-ME-Received: <xmr:A_kya0RaEamWVcmehPlWqZrP4eJHmlmtlPTBHNVstIA9Uy8Ugp0s5fhLOQ>
X-ME-Proxy-Cause: dmFkZTEeC3UXaod0ESClbasEOJAhV16cMNIDPool3vgtn8Cd8Cxoz8/Q7p02QVqP1jt7Sq
    tqQzEgu+33K3TO3l0OYHLILElqx+yKcqZC7rtpNW+HjFir6c1urhMIm0Xs8tOR2IWTRjeX
    r0yklBpKUetJ40qEWpV8CKSyt8oe3UG0nobSapAZLCINfUrVjmF6dda/c0wt5otzhVEDYr
    MLEr3xQheHp+lH9mW8BBwR5G+at5gOJCatd67Rw45DpjI1yIvratCQazQAg15hHVoCEpm5
    tzUvcsXQSMm5mV9tac3Rv2tjCijXpLA956puM0/RS+iD0kTeWFd2UGvTAQvD7tVXzX1zB8
    XSvl7tz4i+moqGqY3VVwcI21DEagUWFFZUjvMwrJFZaE/UvRifshGZKo9PjrDWZLfrExWb
    UfWlnrCpc7cZnv7q64eOjg9WoSlbjYKrjqupANz5ui0t+E8hpb9Dt6+ns/j7MTzHgy2SBi
    nT0ET06zBnaqfDewWwDDsXpHjmZf3ps/vXpkW7M4UguOgy7NYLchq0WhxCqxSt8HCnbaN6
    LuoYyy/lYTeRvFk+QnWCnbchCpGJs/ndMS+rEmgplkmJfl7UPA7nGZ2O0BaQhoQzMYOadk
    n3FG5MBOkAbfN6DaRF5uS7DwdQX1kn4Skmj/ygO7lxriboi3WYXnnhwOKoTQ
X-ME-Proxy: <xmx:A_kya0rpt7DuPuhWB846kfkXYZn6kMva3gPYM1lfQnrV-yLOY6m3qA>
    <xmx:A_kyaypwkpdcZowpXjTZf2SOtHtxysF9RKEQ1vhqnbufg0CAV4Er1g>
    <xmx:A_kya51TlB7hGtwwrMfmLtiaIXth4cINQ1CG4QF52anJjRCJ11eVJg>
    <xmx:A_kya7fa7x_1Zpydp0eijJ7hkaGzYZFerBc22LaR7g7RPPvoDqJJ7A>
    <xmx:A_kya3qMvHnBUmKENik1EDDJgKQvyF8jdNtDkdT5470LBltt9JNvF2w7>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:04:18 -0500 (EST)
Date: Mon, 28 Dec 2026 16:04:17 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: x86@kernel.org, linux-coco@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, dave.hansen@intel.com, kvm@vger.kernel.org, yilun.xu@intel.com, 
	xiaoyao.li@intel.com, sohil.mehta@intel.com, adrian.hunter@intel.com, 
	kishen.maloor@intel.com, tony.lindgren@linux.intel.com, peter.fang@intel.com, 
	baolu.lu@linux.intel.com, zhenzhong.duan@intel.com, chao.gao@intel.com, 
	artem.bityutskiy@linux.intel.com, nik.borisov@suse.com
Subject: Re: [PATCH v7 1/7] x86/virt/tdx: Move TDH.SYS.CONFIG operations into
 a wrapper
Message-ID: <azL42wbXLdD63GVx@shutemov.name>
References: <20261222-tdx-module-ext-v7-0-712075981c3c@linux.intel.com>
 <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-tdx-module-ext-v7-1-712075981c3c@linux.intel.com>

On Tue, Dec 22, 2026 at 12:26:11AM +0800, Xu Yilun wrote:
> TDH.SYS.CONFIG is currently not wrapped in a SEAMCALL wrapper because it
> is not exposed to external callers (such as KVM), and also because the
> level of TDX ABI details needed to perform the call is low enough to
> flow well with the calling code.
> 
> But as more configurations are being added to this SEAMCALL leaf, more
> ABI details are leaked into the surrounding caller code, which decreases
> the readability of the caller logic. The first case is that the Dynamic
> PAMT (DPAMT) change [1] tweaks the R8 argument based on whether DPAMT is
> supported by the loaded TDX module.
> 
> A follow-up case comes as the TDX architecture has introduced a new
> variant of TDH.SYS.CONFIG by adding a new leaf version for it. Selecting
> the version will add another branch, similar to how DPAMT is handled.
> 
> Before the version selection makes the caller logic even messier, move
> the register ABI operations into a wrapper.
> 
> Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
> Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
> Reviewed-by: Xiaoyao Li <xiaoyao.li@intel.com>
> Reviewed-by: Chao Gao <chao.gao@intel.com>
> Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
