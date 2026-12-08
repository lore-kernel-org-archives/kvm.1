Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770549;
	b=tifGMP+xbJtsQRJhM/A8Ktx1o6MWJTiisaD8B3heiH8ESD5EGj/App4a69Cv4JYSwQ3c
	 Y+5EKiub6XX/ic5KaQbd9ivMng2Wg0KnuaAbe7rBoBkKXGfLbMDmeMvG2llwWOFaWOJnF
	 7Uv6vt/W0VoO3dw2ERVj9LiOpX7IynulzdX9uCZgj3jfQKenWFllWNMUfNAhEEyQtaPVL
	 9QRhdt3dzZiBDch3JcaKNA67UJipyViPSr7mjlx/YDVsCGf5C5tvd7i/JTNivneJ3r2QI
	 R9DlTQZJAXm4wWhB1UWrJg4nXt4QGITfvObm9Mb/aDINYLE3Mqa5bIsJbt5Olpo6KSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
	b=x0o7caeRixew2ZWXdQnA+wMF8+SorKAy5chP0VfgZcL3zn2wX4cXfIk0yj8OU68GVWl0
	 nwl670ttwdpZL9cwPfcjddQQ9HD7hU9+LIQO8qJZYjasG3TS9qjwssZonyw6aLFV5vuy7
	 b0v9Zqg2e1YYF7u4PDtReb5qDcsXckVllyWs4jlDT1SCjnHpnrMZqC6GXhQHW+0uqr4v5
	 POa67N0RBJGmAncTt8KhBw+XHAIbxoEQekfZNJjU6leE6OAOwU2T5shAkSW1U6feUfhRA
	 qIzk7pC7yPcXAgzeJWR93kop4iLkQqa2d0wJZULx0h5GsMLR+dHqyKIIhdQNcaV/w/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSVcTUp;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E6F606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 22:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PFSVcTUp
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4c55ba309c2so305083b6e.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 14:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796770548; x=1797375348; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=PFSVcTUpQGFqT6TTz2N/3KuCP91BuEYjrY4gVqXQWR4sA7mODci5PjALVjtSGHsbHm
         /xFgjSX3ybpRx9qRGhkYleN09k5gNubggEAqggIBtMb7zAi/gJzJCzYcWPOEamtw3zbz
         vtUfIRpzHkcPBHtxc/hE01IUPinPxWnlfV7t5XZvoMzghaAUrhJsuXxlE+Fnu1nA6HY2
         6LVA4UcquPGS6oz0broPBNU11d022diKvwPF6YqZE59dv6oAtd0P4Z/JsteALMQYak3Q
         z8dU50OPOozq2aOIuEfhdDOxf0Wg6k3mUfiCdXNHLsFkzK2GWQsqruEvmC1uXKG24j+0
         1rlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770548; x=1797375348;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fdHvHZqH1NBgST9NeAhPIM+iaVHx2EA/fOZXcqxg3Rs=;
        b=LO0jTrHcKJqv+U2FqGiaGnGRpMZwdPKd3BVAct6/EoBjQ0dh7vyeTKHH2IQ4DUb/5v
         QJNO07+ZbTOGL3WDKh0/NvmGixkQ7PGkY3MbWDQ0U0bJfynsZGU8K9bZBDf/N7/MXhT0
         PQQAmslGRU9S27aS2Cmzbe1nVi3/FxKYxgCdYHRAVIsegokVk8EbK6cvfrAUv0KJQa7S
         z4tOE2BoME2tcEJenJayz55NoyAUY65gzwmcj5CoMhsXk/SKjChqWDZ1PeU29Rdp5wB9
         5aztHFzz8a+Fm4d0SNHWz57IFNs7/t4UTcHaD4qpA0dpyyn+R9XC1/tHTdTMH8n/oZp6
         RVkQ==
X-Forwarded-Encrypted: i=1; AL+hErFCAWj0EfP8Hdr21+rzVMeAsERoOKDmQqq2EMcOcltb6Niy5pJwfQ4f6ujEreE9jwKdaKE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9d6x16LQzH6m2qERxrpx5hFb6bZPKxsPjQ5geRyUpZX2QLdQm5
	KnMtYAD6m+hAKiUKWD4ixlXn2qRQ/qzcCfbGXM3aVx42eDKznWQdXruxGeeA5HN8p8Y4Iw8U2Du
	/afBh6q2TvcGRzKSU+tGY5KNoSg==
X-Received: from iloo12-n2.prod.google.com ([2002:a05:6e02:610c:20b0:54e:9044:5802])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:14d2:b0:4f5:6c14:7978 with SMTP id 5614622812f47-57f93d9dce7mr705209b6e.24.1796770548100;
 Tue, 08 Dec 2026 14:55:48 -0800 (PST)
Date: Tue,  8 Dec 2026 22:55:47 +0000
In-Reply-To: <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001335.2306714-1-coltonlewis@google.com>
 <20261202001335.2306714-3-coltonlewis@google.com> <mfvprh56loblfqsot66kotvzndefpgrmk2cothbqzy7h464u4o@ogfvewmkuh4j>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208225547.981407-1-coltonlewis@google.com>
Subject: Re: [PATCH v3 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Wei-Lin Chang <weilin.chang@arm.com>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 11:12:04AM +0000, Wei-Lin Chang wrote:
> A local AI review spotted we can query just the starting point to avoid
> ranges that have a different start. So:
>
> > +	for (node = interval_tree_iter_first(&mmu->guest_s2_mappings,
> > +					     mapping->nested.start,
> > +					     mapping->nested.last);
>
> 					     mapping->nested.start here
>
> > +	     node;
> > +	     node = interval_tree_iter_next(node, mapping->nested.start,
> > +					    mapping->nested.last)) {
>
> 					    mapping->nested.start here
>
> I think it is correct.

Yes, mapping->nested.start <= mapping->nested.last even with the MMU
index tag bits, so querying just the start still hits every exact
duplicate while skipping entries that start later. I will update both
iterator calls in v4.
