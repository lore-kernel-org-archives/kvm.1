Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015979;
	b=xuR8CpzkUXcf7kcuE8U3YgmqmXASZtUID0wpUwbT3U9AD1ff/1qDRbF81euysvrUlJW7
	 9iASc9yseuCmNdd3qJ7aaDtpgxatQ6V1Fz4VDnYk0MJgnDHVu3eDKSc6FEMJBOHTN6gFf
	 goI7KzMLN4FOn+GGlkjnb2RI1Pu5MLyP1sPqHiSyvIGCLZN2D9u+N/LmH8M1bQLdaguNJ
	 YzR5sS9E3717YrUH3epNn07+Ppxm1iD0PPPBil83Bf0JbdGl2uTSpikQaFHgNQknAP9cT
	 SsAIv0IWcSwOxZuhAJxLTDISPLX0Hk3NHrLT3dO5blRWAQXy1xo4t2dDDu6nJzv6/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
	b=Jnen0IIxy5qYVpRUABxmJYReyXfTUHfTLSztsftg3O+OWn+5bmnB54ErhSZSjAoMQifJ
	 9yk9R+HQ0VygoOyLSRjVwNMN0XGW5ReBsQmaOlRotQU+UL3k5GK7twq1N5KvA1JXO4wjn
	 v0GJXFkFHwfgar9ZzpwbUY5yB6C/CgEXNLv4ONTccotVYbwyVnkCvXpZkDn6YeUIEd6xc
	 H9wLtTSE5OZ3s7AmjXgfKlzFP9pZYCpD136x2mWW8aZbbXIoLEY0QghblKWkh6Z6ZfjAi
	 b4b9NYTAjfFKmX1TumYijyVqKO+9Ww3YKeSC3WSelvhsvVRMZxiQ5u25awWu8+QQoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7CF606A32F
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7CF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU31C7xL
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce150734d53so690039a12.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015979; x=1797620779; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=XU31C7xLyzftPfCV5SVYu24dtTBNcvoA8knWxryOqSV0r17YS7Djcwn/nT3UkzNpsN
         Lyo7r8O/Zuwzx16FvCSGOvaIatKALQ1DessAQUPSBsqL+3CkcxXWC76SV6BHWdADWI3r
         yhhDz6795qvXMEaVq+sJAMXON172aRRHMLjy+obBtmWB/e3w5PzYr/zKsgV+M73izdJS
         DTV0duneV55T3XW//ZQV6GiH7jbHQqbNwVGZqOvp/4850G6P89Cq8lZusCB2cv/7E933
         7INv4q82tk6RTr+vkVqKVEN0unDbwIT42PnsemYMoEdf6WQAXwI2+kFBap6Ma4JjzHbg
         8wkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015979; x=1797620779;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wMjkPrIJCWSdriHNXFEqql8NyOqBbeXOHXRik6zXWco=;
        b=s7Sm/fGTep6t77FYw382+1KxbiKm8ytrkHULOp1THNNcTWyrhhr3w7ZllQAdIcK+VQ
         GMryzmuqH2CkAWNeHRXa2p188fVezCyMtHpY27MpWBOSqgf/RRJn9THnulpyPlSqnMJr
         QGsu+T95CiDJUD4LU40gtLvMdFfIl3QYJdu9prGTjPYlSAGFAzIOCnu/1l1QEMjdrsZC
         1p9OWSrtbX1dw1Scso1to4YbWlbcfA32kJ3OV+UaVRHbysYOp9xG19j0OBVan7Jx+8Xe
         Yft5VY3s/T0K0By+xpEpyeWH/zaaMR1RPiS6t/L1zv1fFpNYGNUSgNT2Kg/RIW+OvgUT
         h5Kw==
X-Forwarded-Encrypted: i=1; AL+hErGK/Nzbi0ltSMKEPhfrDQt76qhbKYm+JvAkMPfa7gSpzgaM2R0l2h7v94WFHGHL8Gwp9UA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaWJqCyl/Wq/lQuCtj2LCnvA8ZtKKwoc7kohspIoH1rLqMs2xd
	JmpwqW7d2vAzWVvnl7HXp8brYm2sF+NNki/+49XI381Pnob3I3a1vjrYY15ZbPhGZA==
X-Gm-Gg: AZFdTZf86pnULAtW/yQnnMQDx0u2zUH9ACTK5k78K2pvKi3RERkXmmnHpYb4BXKh1Xm
	hKAJWWJsuZNfE+X/Ia5fZ8zJgeKeM+25ViyYr6mLMB/OQAQh7mT1Fh6Pj1FpPTD1Y4WT2d9DzGm
	qdPgmRzkpsb9Kin//Fp/uvv2YWOrUf9Lf/CF6D2kRb7s3qHiJDFt2BptKmyzpF70pbQoHvC118Q
	ATPk0RD6Uy77P83lzJRB4RRQzgJ8NPzIb8bEn3l+OQx0ejs3pBxgqiK018bQ7R096LnAV+d+5JI
	cUw7rGKr60gQYOTErMlk1SMKNlWlmhXMgT9QrDZncWmwf7LtFIwAe5O+0MdjRBke/NVhC4tEVi9
	sue1X/WBVuOl7qmezPILF4e8X4WQzziWb6Wf9vAqNAEgG9y2v0P94SrbbrDpEdCgvBH0qv/CKum
	yvty/1Bkb6LNUNqNd4FVwZJ18k1IAG5cQaLqi4vwKlJ0duUQXmrY5utHajcaURKmnYLap8EFblw
	dAutLSNo5R7yOMA/YjSG5ayMlull1CQsv2i3QVRQL0qxZ6LDfjYJQLdS1JMjVxG+kM1zjeW6gqs
	uL65fgmdZ88RUkzuUDS3hOj6WgUw1VO0KL5zSw3QbGL4GmQ4z0hh5LNYoXG4V3JYazaGTGgA53r
	UYT5Dl1gExg==
X-Received: by 2002:a17:90b:35c7:b0:3b8:7038:f234 with SMTP id 98e67ed59e1d1-3b8ba1c734dmr2801764a91.2.1797015978399;
        Fri, 11 Dec 2026 11:06:18 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm4899854a91.10.2026.12.11.11.06.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 11:06:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 11:06:17 -0800
Message-Id: <DNI4ZZ9P0FC7.1U8ED3BZ4FCMD@google.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Alex Williamson" <alex@shazbot.org>,
 "Josh Hilke" <jrhilke@google.com>, "Keith Busch" <kbusch@kernel.org>, "Sagi
 Grimberg" <sagi@grimberg.me>, <linux-nvme@lists.infradead.org>,
 <kvm@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v2] vfio: selftests: Add NVMe driver
From: "David Matlack" <dmatlack@google.com>
To: "Jens Axboe" <axboe@kernel.dk>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261204015203.318020-1-jrhilke@google.com>
 <20261204082456.GA17602@lst.de> <20261204091115.6a24dd76@shazbot.org>
 <20261211161142.GA26447@lst.de> <DNI4AKYE1PJ0.31TGFTR8ZY1E0@google.com>
 <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>
In-Reply-To: <1d84211d-e593-4e2a-9c46-6241ae889c48@kernel.dk>

On Fri Dec 11, 2026 at 10:38 AM PST, Jens Axboe wrote:
> Going to agree with Christoph on this one, what's the point of this? I
> checked the commit message, that also doesn't explain WHY this is useful
> at all. That's where I'd expect to see it. Also puzzled why networking
> has added a bunch of those, but don't see that at all as a reason to
> proliferate that.

That's fair, the commit message could do a better job explaining why
this is needed.

The goal of VFIO selftests is to test VFIO, IOMMUFD, IOMMU drivers
(Intel VT-d, AMD-Vi, ARM SMMUv3), interrupt remapping, and interactions
with KVM. Basic tests (config space, resets, mapping/unmapping) work
with any PCI device, but PCI has no generic way to trigger DMA or
interrupts. To actually test DMA, IOMMU page tables/IOTLB invalidation,
DMA faults, and MSI-X delivery, we need a minimal device-specific driver
to program the device to issue DMA and raise an interrupt. The reason
we've been adding more drivers in general is to enable more developers
and CI systems to run these tests on the hardware they have, rather than
limiting to a specific NIC or accelerator [1].

NVMe is a standard PCIe device that is present on almost every modern
server across Intel, AMD, and ARM64, and supports both DMA and MSI-X.
Without it, most bare-metal machines, especially AMD and ARM64 hosts
without Mellanox NICs or NV GPUs, simply can't run vfio_pci_driver_test
or KVM's irq_test at all.

[1] https://www.kernel.org/doc/html/latest/driver-api/vfio-selftests.html
