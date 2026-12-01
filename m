Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150394;
	b=zNY4L/dCSAJS0ivu/ZAzr7VtHpQi/5jYZsc3cCnqKPTosNuhMPaEeGeQRgwU6UcYrc+T
	 6p2Ljlc7FyaxB7a+hT3WeiAfUYBqVUK/HM65c2LCoRGloqdDzZ5pd9zzxVtC1CPSNm1Vf
	 Pz81PfOOBcyXEgu8pxUumSJ00OI7ll+aiHfayZu6qDkBnqHKe4RdnhJwd1lsyNxzwFLtI
	 t9qyub0j9EyM2Idqog1X9sGVcxcujjN6sLLkdSkSiPnRgZpF1vKq/yYllCRtVAS9FXcUj
	 aNc1yJBR+Ez1I+gdOQG9l+kRL+l+PgeZPy3b6MtpvB9GS9+LKfZ4IuPu48XrycP6kEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150394;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
	b=o2IZ4SMSTc++HlsstYAbE26goCOz+M9MHDLkzg0Bb4t+9gdgsGru6nW7nOeC1Wxsa2e3
	 8kXBRlV3Fp0cuAB4O23svJFuFC1sx4EI8TVo8XdalFbHnCa9rmDRfTiPeh6w7P+n+wN87
	 iP1rDtENol51U1irN87QaWawZZ6kcunnWGpMPfSNyXpn6m3MOLtShmFvB+RbxEHXUACml
	 gNr4Z38WuZpefRIWP6jJ8WzxHkM6z0a4CIWvX7Aa+jc/KIwN3fGfFRhb1rmWASxYDY1LY
	 QwFth69VmFBFDhZvpj+wVvJFJYlZFZ9z5A+9FTpyLZj8nVGs4vUwpXwZEmUveYAYohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="ik+9d96/";
	arc=none smtp.remote-ip=95.215.58.60
Received: from mta1.migadu.com (out-60.mta1.migadu.com [95.215.58.60])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7CC606A322
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 18:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ik+9d96/
X-Envelope-To: kvm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Sq6Ly1kqiRZ7hW/4oowINpH/NFiOiCNqEWgU3mqyry4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796150391; v=1; x=1796755191;
 b=ik+9d96/gx4IvKTsufCAEFph0E3+05vykWVb7eaIvZx03P0JVGmUDqNFu2vrjXHM53QtcWcm
 hxN0ybOn1P6E/Ehlcnl7fuH2fCimD0Rg77p4RqOrrBzUaRkZixRhR3VbJuk+ZIhNaVgjzeBuo1s
 G9b0FlOnT+M3fV4qEhIhfJWk=
X-Envelope-To: kvm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a83481f50622cc81;
	Tue, 01 Dec 2026 18:39:50 +0000
X-Mizu-Trace-ID: a83481f50622cc81
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c35549daeaso344e87.0
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 10:39:50 -0800 (PST)
X-Gm-Message-State: APuU4Z9cQEbhu8OdcNxfMApRmGIARIddML1YivAs3VLo4z4UvshNP7cE
	4Mvt9/TzZQXWaYg1fBUeg8zW5TSUEP7GrFxAV17Juj6xQvTcfXawteJQBQUEYWt6mSDFEPW+yPr
	x9Q2dybakdNteIL8pCRWasYFKwhWyMlNmdF/ga7Zu
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1353275e87.5.1796150389585; Tue, 01 Dec 2026
 10:39:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130142534.219108-1-steven.price@arm.com> <20261130142534.219108-9-steven.price@arm.com>
In-Reply-To: <20261130142534.219108-9-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 1 Dec 2026 18:39:12 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
X-Gm-Features: Aa3M54re0fhl46CHOrOPVvDfgEa2OEcUR4gLQBQfgYNywCGxgB2Q_ODgskSF9wk
Message-ID: <CA+EHjTxyT-DCnDHhARddsFJhaEBCLFSMERYvCSpzaZiHrnh0vQ@mail.gmail.com>
Subject: Re: [PATCH v5 08/11] KVM: arm64: CCA: Restrict Realm memslots to the
 lower IPA half
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 14:26, Steven Price <steven.price@arm.com> wrote:
>
> From: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> The upper half of a Realm's IPA space aliases its lower, protected
> half. Restrict memslots to the lower half so a memslot cannot be
> created in the shared alias.
>
> Keep the existing post-creation move/delete restriction scoped to
> pKVM. Protected VMs, including Realms, continue to reject dirty
> logging and read-only memslots.
>
> Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
