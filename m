Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014327;
	b=36V8te7971J4tPfaY8PaMGd8ZmLB0lt0aXeVBTe0TGAEUhQQYlXuEDceY5ZVMPJpa3R7
	 fzGmVzc4xIRV/DMnDB6YbRu3+daxtp1JZ/x/Ewz4bPsl1S2RKNu2YmKV4COwfLNsigVet
	 WN6j0TpelIsrahlJjvXrSlCZFujDvUnM8bNZnCXIl7u1BfvywDNeIJTdKFlq/Se08NR71
	 lC/gAl5dYFaDf1AlyhHbBIR10gslEV8siB5miJyiw2SOprOKnrKwPgM0Iqnk+kjujKFFR
	 S+8NMM+7DGRaWyX76c5tnxJW1yyqx9QSaIwt+aj3jyzljo9J7cWbyeWpO3GhUprXuUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
	b=vAwQeQRzHo6tBd2udXSCwnWXDFmmr6qnu0hd247ODfsqaX2f5IBjscj5OliApT4dXPwa
	 GRYOCT4Iu+2Z8aDjWtsOBRhodg/Evb/W3RNxcksg+WrUEEbVq7K4VE9yFUJ56wB5DuUCg
	 QU1yCp5rht4BDNs0RC+7kudg6T0byxKjAPbgtRuwVpI+MmMzC0Kuh8aJDABNWIdxXqAMR
	 2xaroopY6cHdiedpcL7i2TE2qXoatcQOSZ/MZ4hkguXkaZrLE93vRapZgz4rQV51+jcD8
	 4F+3Weyb7hG7GCbtixJptSWG9ehmhy2vSKRKb95DpeUeUjV2fWXIByKRBkBF3uIwYaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jP2MUx6l;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBC4606A329
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:38:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jP2MUx6l
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f046b0adc0so7440975ad.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:38:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797014327; x=1797619127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=jP2MUx6lBh7TXW8uciuReV2Ot0RZYZv7XOI+76+fH1K0OM1V9Rq6E8TMZdFCXgwA4L
         df6wY2YXGdK+yaEZUxoDYta81x7Tie4lZUV+Uytto4NpnFCDP/dTEDi72etXX9eluRmh
         bCFWOFV7lb+b4aRf0VAJmfDLOkZsLZPedVOObvv6q25zIav3J+Fc8utbDc112ZGR4LtF
         hFA3q2Ycuvfayj5kG4qoN3z/RGgogqHgeAPMz/uCgmK8Mt+1GoHdlxbXjHiHwt6BTuCp
         jcXoH7h5oj4uxRXJP3p2QQHa0Dlc67bXhFRBs+MNWgvASI1gd1raCC465VAE9OXAIkCs
         Zaag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014327; x=1797619127;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e1Mn1tbsMmxxw98dHuyWJBbhF+3OO2OHg38yjRtd4A4=;
        b=cGG8rNJxmCsJzZTIDutPZp7d1mKafatJbTNOkeFyPtN0PIcOFFbxa64Ob6Z6nhHCgW
         DxkkZcGFbOgxmUZet6PlQUOdAvnlE3XGKGmsjZiN/1ZnL338LGwQbTfieFTO5IXy7fTY
         kLrdAnfCkAXpIITGqQuJ1q1trI0bDIJYze7W9qldgd2l/ULRlcMOEaG48cuSAD5NY3oK
         5LK5Pdq2D1AWYWkI0bXJwSlhiJnqAi114pUMbnC6GbxU2TJBvPWQZxj9pv7GBZQJ1kqN
         HNu6V3PQ5idsnv5y2WTpKIlgTCXphRGoqZyl5mrbx2hTe3lu4BGJkeAqHsq1vyFJ4qsP
         PXCg==
X-Forwarded-Encrypted: i=1; AL+hErGctGl4L/ucPzlzlNxlN3sd0gqEgrn5jSbw4AXPyBXmIkaIXR2QwnoMW3EkzPLRyEgrZZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdTkL4NZkZRiWbGlzYpDjybqAZmDPrtsOwoyTSfgpxgywSp9Ch
	9k848TDaQ7XNKQwAWi2lQAH4tSJ5XPKsdx/BT+NrLJEeNRMBlc+trDpzXQEdnP/IBAQ=
X-Gm-Gg: AZFdTZcxNxjwW50nMSI7w0jS7VcsCSaTpxMoWP4i4KYxLZwcAlLwMd+h9+Wkh/SMd0Q
	CLY1UOTGHLaO/d+YQ1rXw0VCCWx7ep6eqd6OAdybH86hSkjjWjyKttRRhMqe5fnoT++p1yLJt70
	k9jcGsMChbn19NjUxLz7O86KV+3Jj+WifFLi8zJYoIxp6I5ixgD7QddvZshsYJ3w+jhl6BCba0S
	IdJ3SRWsZJWRpWKrOVe9ImjRjNa5q5zMVDIv/ku7hBOnIwr+1y2vsVMe7fel8VW2EXsiEo1nzuk
	EzcI/0Bf1BPI0aAaav0O97+/g3fb7RsqHyHSIOi17G1czKpmBSPltw80sbuDtR9ktCNif0V/dar
	uUpIUNzB6yX/JHS1Jy7BlQFqztmSIHr9mzS6thkl2nzgn48qHE/rK3RlSUylD3ScbQHfcZB2EKA
	hCTfrHD6PThVH9VDEplwJ/FwKQG++iOvYd93SrYq0RScg9uzZxKXHBPkW1ogJNG0kj6XKPciUZi
	FODU65IMvLtcI5vaY7VUkD9hDwVfeSIKfKjPiuOYwO7O8DsOKwiyE68OWzdV80nHx21viQfHYk8
	NbBB/1mnie8cooVHu/eaY5BGgJ8QfXZcX6q6VoDQSOizp6lsmW3YNXCiumPrPkIm28apxY5pKgk
	cAcrD6oPezjxrwRC5pxhxpK0+sEnY5Te+SQD/406sIYGV81Eq
X-Received: by 2002:a17:902:c950:b0:2df:3b0c:a6a5 with SMTP id d9443c01a7336-2f47b58500dmr36872125ad.9.1797014326722;
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9b8413sm23549165ad.75.2026.12.11.10.38.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:38:46 -0800 (PST)
Message-ID: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
Date: Fri, 11 Dec 2026 11:38:45 -0700
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jens Axboe <axboe@kernel.dk>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>
Cc: Christoph Hellwig <hch@lst.de>, Alex Williamson <alex@shazbot.org>,
 Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>,
 Keith Busch <kbusch@kernel.org>, Sagi Grimberg <sagi@grimberg.me>,
 linux-nvme@lists.infradead.org, kvm@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Language: en-US
In-Reply-To: <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026 at 11:33?AM David Matlack <dmatlack@google.com> wrote:
>
> On Fri Dec 11, 2026 at 8:11 AM PST, Christoph Hellwig wrote:
> > On Fri, Dec 04, 2026 at 09:11:15AM -0700, Alex Williamson wrote:
> >> This is a device specific selftest driver, not a general purpose
> >> userspace NVMe driver.  We're implementing low-level tests around
> >> DMA memory copies and interrupt generation.  NVMe is an interesting
> >> device for this as it has the potential to support p2p DMA and
> >> migration.  It's also ubiquitous.
> >
> > As have others using spdk.  I'm not going to force you to use
> > any particular infrastructure, but please do not add a user level
> > nvme driver to the kernel tree.
>
> I'd prefer not to depend on SPDK for two reasons:
>
> 1. SPDK is a heavy external dependency (pulling in DPDK, etc.) that
>    isn't generally available in distros, CI environments, or
>    cross-compilation sysroots. kselftests need to be self-contained in
>    the kernel tree so developers and CI can build and run them without
>    external dependencies, across multiple architectures.
>
> 2. More fundamentally, SPDK owns the VFIO/IOMMU/DMA/IRQ layer itself --
>    which is the exact layer VFIO selftests are testing. Our tests open
>    and drive VFIO and IOMMUFD uAPIs directly (testing all IOMMU modes,
>    specific backing memory types, intentional DMA to unmapped IOVAs,
>    P2P dmabufs, wiring specific MSI-X eventfds into KVM guests, device
>    resets, etc.). We can't hand SPDK an arbitrary VFIO device fd and
>    IOMMUFD IOAS and ask it to kick off DMA to a chosen IOVA or fire a
>    specific MSI-X vector.
>
> For context, tools/testing/selftests/vfio/lib/drivers/ already has
> similar minimal test drivers for IGB NICs, Intel IOAT, Intel DSA, mlx5
> NICs, and NV GPUs. None of them are general-purpose drivers; they just
> implement the bare minimum needed to kick off DMA and fire an MSI from a
> real PCI device so we can test VFIO, IOMMUFD, and KVM end-to-end. They
> sit behind a common abstraction (struct vfio_pci_driver_ops) so the
> tests themselves stay device-agnostic and can run on whatever supported
> PCI device a developer or CI machine happens to have.
>
> I asked Josh to Cc linux-nvme on v2 because this patch symlinks
> include/linux/nvme.h and we wanted to make sure the NVMe maintainers
> were aware of that dependency. If you have any concern that symlinking
> include/linux/nvme.h creates a maintenance burden for NVMe, we can
> easily drop the symlink and keep the small set of NVMe spec definitions
> self-contained in tools/testing/selftests/vfio/lib/drivers/nvme/ (like
> nv_falcon does), so there is no maintenance impact for NVMe.
>
> If your objection is something else, could you elaborate on what harm
> you see in having this under tools/testing/selftests/vfio/?

Going to agree with Christoph on this one, what's the point of this? I
checked the commit message, that also doesn't explain WHY this is useful
at all. That's where I'd expect to see it. Also puzzled why networking
has added a bunch of those, but don't see that at all as a reason to
proliferate that.

-- 
Jens Axboe

