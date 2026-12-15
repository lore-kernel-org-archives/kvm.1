Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350049;
	b=LvMvoEDNDjVxzjBSK3i94H6g31O5BQqJfxKzwUKstxP4r3c8tYCcKXTsHEIkUvunLI4f
	 RYWjcaOHU0jNQ/Gv8acznu8fQL99p3ZWFjitTuVUknecrLisOlJuD+J+mrcFGMgjl6U+m
	 1Dm71ntdqHhyp4ljgllDBF68ZJYXZuJ+CC6LwON/xgL+ddKAl5Fd2Y153M4teRmZ3D8aa
	 h7MUUYJmpGPAKpxmeHQyNLb9txjsBykCnfTrtfYvMQoXny1I2ykzPG9yDjIeIyz2XbtPJ
	 4tayKJUzRhSCZCPDl4VtIG3BopVOhwPnE56iCmJc8GpScE10NgKo3nmKR3mGtFlp1rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
	b=KGgIno+CbnABDv9MdW0p872QVhhj7s0rN4BbR173k+TSu43SHsOup0YUJAdJNDPeStu/
	 qQ5JiaWo2aoXseoXM5h12j0EophiGYNHUrMPOCzFhcyQciMMnM8Fgl/eoXBIbnofgvNiX
	 g9uO6pFRBPRRxwFD36LVWR1mfqU3AcwZHJbuvzOVBoshG6+Uw/IZtq5FQo8Bjf2N64yqr
	 RhCoD5Gtl7DkY+b3D9chhzs3um5MW9ALUEPTOUb5r6KJXpV2uM/18zTO9NM+lDG7yI3QG
	 01aM1RWnkwiXDdlVw+HQJC0mLfXBTU4kSws8dqqkPmQ2hflQeSzF3m4ub7/h3WVd71Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sentinelone.com;
	spf=pass smtp.mailfrom=sentinelone.com;
	dkim=pass header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=TOk7AbC7;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA9D606A322
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 15:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBA9D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sentinelone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sentinelone.com header.i=@sentinelone.com header.a=rsa-sha256 header.s=google header.b=TOk7AbC7
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb8ecdcbb8so781475e9.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 07:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sentinelone.com; s=google; t=1797350042; x=1797954842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=TOk7AbC7SfUPVwEiKkSHSXqHiN+UKxKzcM/4jVP+O43bOfYSjCSEUW6y9wa+57nRU9
         Hr+li+tgIq/jDoImNwA7ov2wfgiszC8pir1i8lRa02JKSJKlFQRCvjttr/wriP5xPUM/
         zPiHENFLX8WEQwAp8wEITQ14DOQcL3zqappmGU9s2MXqmP1g1K5SibfOtTacJurj236G
         zbx3qMMDcWoEfFhTBDo288iEQRFrvZJnZqLfMZlC7dSJN0/xAXGfgy10qWkhLqGfpm4S
         uU7j7DWO5y575YUIcv3Rb2fXwDbbfe3Wxi4SvVNgUEzsMYE3MCMbgRYBVlVxFFYqZSJ6
         8zHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350042; x=1797954842;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=177ZqiaHawSKxHmQmIlU71zYalzJLTOqZWa6yd7rXoA=;
        b=sFyaU7ssuq4VuHLC3JVDUHM/SZpkYxk/rOTpXrEbHFaPZH5NKco7EqBUNEyP6Lzp0T
         hxUqnLPFKcAwwOiO2FpHJZ+NlpaoBKny/DFfvOIFYQi+tIlJhg7wGtXOCJKoxPWowaTr
         gnBo80GeDabI3UcEwqD1z97s5NIODqT0aWu7QBK9qSdpzMxKGwQI523RBwCbIjJ4vQFw
         CRxGDp7w0rMQ72fXEtsy8cczeHbZ/wqwYKOQsyNZSym7ge/NdeLCG00kpPUfwuzzkc1s
         +zKfwyU7k6NmULQTEqr+XKY2yW5GTg6Z81Majhr1fOqhOmstNwJWsUaHv/oDeF12Sr92
         3DMQ==
X-Forwarded-Encrypted: i=1; AL+hErGeIfqI/EXbS6jjw8ws4C79Zryp+E0PuN8reNiAxHCuLqm4Pmo/2SwZomzXtRBppJ7CBuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkfzYrWn2AN3IIZ5RuWlZ5ExXMGwAPEZIsqbrze57gwbDH8ATY
	Ew975gwSwKnr26sRC9tB4Kt8ZPdoN60da3a7fsRkTsXenAH24SZSd0FEPxpPMYgHmRU=
X-Gm-Gg: AZFdTZdclJCm4lX71tsUkKsXyLgYukpuBna5Hpf1JjSyC6D7RMrzolQbUN19hIxFBg4
	iO0dcPQV8RPil5en8EKAsZ/wJea1V42xfZDE/ugZJ9cBi1DgMiqX5Jum4mFOnPhNXB+B3HZtavk
	80VYy4LXasa7kSQNz68PuHypL2zU2FyimMG9ZyzYYfBrXxY58Nm22nliA4uFpchSmmU84mdrDzJ
	I6AzYWS19CMIBMY1YVTrB8mvatawBtxO/oChmEgT6+XTzpNQzl2+f/C+UF3TY9DUorEhchriber
	Ju1m3t5bL0hNH/2xZKhP7uM/4jr65JUf9/BMwkN0cExEYTFmLDPtDImufM1fLgrFHPodBQSuFSH
	nR/Goq2NPGhm4pZr5ERav9CGB4oQc9Ide1Mr/t0qQWe8bSetu2Hfwo9iNlVEmmh8StYf3WHPQTl
	7+vQ+olW0Z5qoAI1UQZpVJlNfmBwpmBreG9R8ZhIm4BPn42VPKEnIxnqTxEihBYOVD6qqlW4z+y
	FiXi2HdxGUTFxHSNBU9+GFftL21cnYrzIPXTIqdDEcFJ75JmaF01Ki4G3pHQ/D5ak+zO8317sOj
	qOy4hwB3Ox4nAtOiUiXRXSohRc1am26Rnyfk/Yb26n5JFqRGqvvleZQEV/CdbMxCICU=
X-Received: by 2002:a05:600c:3f14:b0:4bc:3acc:123e with SMTP id 5b1f17b1804b1-4bc3acc12c4mr169829885e9.2.1797350042330;
        Tue, 15 Dec 2026 07:54:02 -0800 (PST)
Received: from mikeba-Virtual-Machine.. ([87.58.82.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm4829246f8f.10.2026.12.15.07.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:54:01 -0800 (PST)
From: Mike Bazov <mikeba@sentinelone.com>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Andrea Righi <arighi@nvidia.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the guest
Date: Tue, 15 Dec 2026 17:53:14 +0200
Message-ID: <20261215155318.112500-1-mikeba@sentinelone.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb> <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Fri, Dec 11, 2026, Alexei Starovoitov wrote:
> No need for map_get_pages either.
> Andrea is working on sharing arena pages between host and guest:
> https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
> With that the prog can write events into pages that the VMM maps.
> The agent only loads the prog. It doesn't have to copy events.

Hi Alexei, Andrea,

I have a similar use case with Kata Containers, where we can rely
on a cooperating guest userspace agent for the BPF control plane,
so there's no need for a kernel-side loader.

Andrea's work looks promising. However, using arenas directly would
require reimplementing much of what BPF ringbuf already provides,
including variable-sized records, concurrent producers, reservation,
submission and discard semantics.

Would you be open to supporting externally backed BPF ring buffers,
following a similar memory ownership model to Andrea's work, rather
than exporting pages from existing maps?

The goal is to preserve the existing bpf_ringbuf_* helpers while
allowing host userspace to consume events directly, without involving
guest userspace in the data path.

I'd be happy to work on this if there's interest.

Thanks,
Mike
