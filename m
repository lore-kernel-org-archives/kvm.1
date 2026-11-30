Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027423;
	b=rXNmrs0olHENqVjy3evvhoaE7SiUj6RbtxTGzGxl3b4/O4hzx/1vTqe/H6aFvyC2khWc
	 FJudK7wrRrIsmz8uxMIeq7C+diRd/xHvVH37cjQuvEOT1xRoAImNXlnCfxZvBDlkbsXK9
	 L4HzT5nbGOP/ucCn28UV6jjGKmZepuDxiIK1ce5Dh4mplwY5bKBTdTQ09YtRu2At4pV9X
	 4qjqBm0qMRYisOQ79TYlEzb2gHxj6aWr8UKeYI1cqOZujilDcTqRc6hPi9E/JLIoVjPXI
	 QGRvPKZKSxxu2SKhjy1wFsaGfUSEf47lCgD+UIlXKdfs1Z6JjgOvVEReNggOFHk8sUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
	b=IvMk+gDQOoPoSP4MQtdBDsirPmwU3dJGbHG/OU+R5qQaeIZstu3LEnsQwnGd0xzpm95A
	 U37zCexipVpLhw7YrvxJKA+4PEmFaL30Dhge9CEK19m2qw5wp6oZUKXQHPoZXUCKC1tOo
	 IEn5s9+iWhYjLG+3DhNTAGWL0LxepJD1kCktjgrp9doafQIxbiuVk42ScUyeLppDcnHHC
	 TS1+MXUxTxiPfbYaD7Z4BrZqEgfXDN7wJDjGPYZo9Qv4YKLdhzxmcH/ckYdd1lq0NskI0
	 AdMeC4DakxttlQL4DkDYGPPZ8ZImQquiCR9GqO5CNZgiPNBb+2NLK/nuOilXP+W1Mhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O5SW2Qac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803B9606A32E
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 08:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803B9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O5SW2Qac
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso55802e87.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 00:30:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796027421; cv=none;
        d=google.com; s=arc-20260327;
        b=Mlcr1LwXH8yufVtK4UrW83fohi6Tf/CkSli0KAnm2OikSMxCXtTuQtqIQ3+ws505Rc
         +opD8Ge/wvRp+0r/l5+EddkX5OmWQkz4e1dn/0ReGb9r9wN6Qa9lkuHGOAkXYbjyBysC
         b/dRG4PgmmdqxlsoOpoQYyb0JGvsTFUQ32eXu9juE5AbCpDVeqmoyzDRGfZjBbMckEZ0
         IYwkIB/5sKfNaLckjkyUF2D1QqTa2EjhNUEqzGJemmiHEe7U86wXZX212XyxFWvnc8rP
         YxNFKqZkMWKBFQpXj5mlKgwmsiEfLtYk5/tKh5Rv46OZOheYWpE78Mw2055zLpbtpLgq
         Fh0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        fh=eX0UUv20AwtGz/6DjiJ0HF+j7ya/SvNd9lj9bQBJBfo=;
        b=HTkoA8dt6SKDFgXnSzRPpQgDIPmQN7uEJYejpypvM4VFre75LlAZKRiq9v47XIv52S
         ysvRMcy/PWF7Z3/mwU436HrjnAUeisuTZo/FZ4xWtOleDbVHiByGCYt84T2/+aRKECF2
         jfQZBvGII+87iIDkM2MLdD5O1VrLAfbNNS6CX2wAQFNmYKn4GrPqywtfjV6mxJG7F03c
         lcCKBP4f8yfwuJT6zGE5TbmqL3cnWyN3TEFMQd/Zm27WHm1+7oUZ3rLqv7cbOBQL8vRp
         aiexoQuNrkGLISKy89teIk0a2FgS+hTc5ICrdL4MyAMqbMJR0pP+1DBC+i3oQotMmMrj
         rfHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796027421; x=1796632221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=O5SW2Qact3SQS21Yc7CrooGxOO3kw2IEDVipCVVZ6w4OgWay7I72oaD9ByyXgF56wh
         j+8xqDFefn0mK7qu76nULCkse1eZSJXIGSk25TXsqZfCGcQ+g8WWrJOj53bU9m8KxkQK
         3N2KZZUQPWhbKzvllbPTtnBIgF/yU8Z1GKmkgCZER6UHHt+WfoLMsEarUG3D1/HHWkPR
         eMmjmb7KwPYGU7545tqYZyd3au1CxB9EQpNfcIDnOTGJH1bjAMArfH/l5x0cdOaM/GT3
         NrcYydFtiRHlqi8fnxUjkX5ZSqviGW8ZF2v6LbO21ePxqAAwjsCV9R0zogTp15vNY7Cj
         Wgyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027421; x=1796632221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RbHsLm/xZ5sU4tNuYyPB+W5kT+rBAEW7EBWpy/Hl574=;
        b=haaH2pB7ylIIh73EN6ACs4q/x4SEmE4RHL5vUIkZ1HYSo0zyieWmLSBDett42ltiRK
         cm9Cgr0UurkDg5fbsDwJ0HjLFysWEzGCjKpmQagRpG63uvcJ8hx1nqB4mk7pCnZPKrDY
         M2YLIpTr88qIqkqKTIo2euCAzjfgU9xwG92Jm5wWFIHnVhwe/hzGLgyKtBlFP0DxQF8L
         58P2ERfUMnUFmou+9m5uvFTfrqfCR6IXyq4UllulcqROsOFrHYHKI4CexiQcaQlTvmfd
         37Z933FtjiEAVZ8c/zauMrI52LMZwYUzIcc61kOym1M9QC3tzHbOYZmpY8h3mE95pGNb
         AzaQ==
X-Gm-Message-State: APuU4Z8P0YB/86VUzUqT/ETqwNrXCdPECiOdl3e5jqgZXcig1vTBWSJC
	iUrZBuGu+D3SvCkFHQZaVjQZ4Caro5HP9Xi8gcNJ/FMfEPIduGRo5nPlyVD1LIz4t5vc+iGFMt8
	tIP8TqvZKQb87rwX6syp2yB3MSOnmSTgXmK6uX3mx
X-Gm-Gg: AZFdTZdu6L3eoH5BK7RN2d4iF1DRViDpxh+Ok/t9OUbnbslvyVWXiy7UHk7XvCgtZ+I
	huzP7RLo1d/w504Iyy1F53WWZqdA7XnpDfEHNe1Smcn9oXsu0s9L1QXMtluBvlvItC51jFQUPGs
	erEZ6gCrX3+VxxG4tZetmZ/D2A3J08CaVF3/3gN8+XI8HVkgzSVcR2doTi0BOIZ0zJxuwCpYBjs
	DkogxaKkUqllaXdpDErFCOMftXjqWwgXx5IIbTzL8Q90hCH70EgdWREpx5i8nim5IJ+9B7qPNUy
	f4nndQhp1oo31tUwb+Mmy+JnsoOuDcM9c/w2jaGgcBTsGT4Q58Cz5lPfj+o4noOsNCkDgZRh4ti
	C5maECS+OsU8IMZKQx/u/Up4lUuMoEmBwhJ32MS8ysxyEwWaD/K00l57PN3szQkpYUFxjj8CO1A
	CN1YMAtKK3TZJaxWkGb0hzwQKciQ==
X-Received: by 2002:a05:6512:3d1d:b0:5bf:f0fb:2c9c with SMTP id
 2adb3069b0e04-5c1c8256cebmr1039039e87.5.1796027420241; Mon, 30 Nov 2026
 00:30:20 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-5-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-5-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:30:00 +0000
X-Gm-Features: Aa3M54qgi2JEjUd2nc1TLASUUWrcoAoW35U7grNbPn_a1ZlMi5eEGPGFwwZACFk
Message-ID: <CA+EHjTzuPrBL496buei0gNaKgX7AYsLpbQnxGUwR+c_08U8uBw@mail.gmail.com>
Subject: Re: [PATCH v4 04/11] KVM: arm64: Dispatch stage-2 destruction by VM flavor
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Steven,

On Mon, 23 Nov 2026 10:42:24 +0000, Steven Price <steven.price@arm.com> wrote:
> Select the stage-2 destruction functions through the VM's stage-2
> operations. This keeps the native and pKVM paths explicit and lets a
> Realm provide its own destruction callback when Realm stage-2
> operations are registered.
>
> The Realm callback will only free the root RTT pages, because RMI
> teardown destroys the non-root RTTs separately.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
