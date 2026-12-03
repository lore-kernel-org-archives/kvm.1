Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262057;
	b=VTx/dlB24MRKffF8FGdIzdNDGgLdyrd5rYkKaCHZzlR4t4mDUNOndziK5dPi7KYsa8iX
	 dZUI6YueU97O7fgYA1AdP/c6oBeWAU8sspRiAxGvcIuKTOOCLosE6MacxXn+VCw7CemBH
	 JVoqdUgAzccuWENxTEqg29Q4jMZ3NgBBNd8B7adrnFpBpFdOgrtlq4UREcNkMWv5hUzte
	 rbuoeNDUkih5jJdW8SX2MBe2S9AZtase/evWNzF7tvxAP0EbSBYIQKYaUIBXicNln5/yG
	 x9sKTdO25EVh5N4LVUBqz8BfAQcn4xMwoenkwMbi++4EVJrq40ikp65wuH1Io//uSPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
	b=FM7Sm4xruWYoptoE0ofeoW2B99GzuGQcvnjemx72F51rGuUBszrLzZvyZumB0Zl+/a6s
	 sdTzNY/oJdqYHMBSgewYamFX/1Le3C6jl9Z0c2at/rkuv08xEFe2cxOiW9XJwwbexIm26
	 KOWWkWtvUOnssfUXvBvH99/ihYFFxqinh1LpyJDHsVv3nD7amFhpkCyomof5WZPohibDC
	 hg2wUYYM4y/IIvKo9dvVrV+mUL0rmG7hWFXrRDoBI79cDKqF3P1C+1quYAXRjx/d/yMYD
	 UhpoY8NKx0pSIMJyp8/w/gzg/pVkMaNMXv3PVa552jdNUed1IBeSifkmbjeSj+xcbew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48475606A681
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 01:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48475606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REwJdNLp
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1ae7fc5681dso1229c88.1
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 17:40:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262056; cv=none;
        d=google.com; s=arc-20260327;
        b=hOmY9Gsotmrv2vzGNI13Zog0blBr5DdxO7xuKCwgXEs+KeuWBnh0YAK0eeyRpmiEtz
         RqX+SG7SUpqvXylzSC1EbtPoTQE9JA1U7LZMipWhUJwMIGPw9jz3kDP1tBbOjIyJFj+c
         qqIR0LZRR63hPEGGI0S0UMyQhzqqzZbaL46Z36QFQDZX9tDlBlprYMoW5G8DmxCDTBB1
         nVswz+8Ei6sa89riYVz+X8+PsjA9FKFGb5wIof3QfHzQOIrFmc9B7YyasPXTmoIrvRS2
         ipCcetHWXaSloshL2mR9TABXSqlmgA2EkTsER/pkU8WoiGRoYrRN91q9UPRgaJoInANn
         crwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        fh=JCcF8GR+7JMsXKWBd5S+SmUfaW4EzfmYwQC/A0Tsp+E=;
        b=b0dWQyW1q1VuHWWLxEtPwnaVgHnpMUpWsz+XqT5mKMPMa4VWnSsxMPcgVy2Xs4g260
         c0h2BCLEO8kZapQxqVfle/5NhQioebQ2rlh1h/KqoiCHhyNoMV7nh26ImK/8y3xzsIuT
         uaGPGzVCOjxm9sbKZOFvCgvA5Des8+bOmmm6g//ormAeNrF4aZTe2boir+d2TIybETYo
         +OmoXdr4arzq3jE7IW88pUF7VcIBGRevLTEAfHyYs9K0Dfw23xZCGVasy2/xCzaPWcRx
         z7H1VyOK5DOYd3aLbwGmxGMwN0dARBl367/CxKhM3ACFy7wDB09u8Z0OqegGHgHp0ZXh
         ajiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796262056; x=1796866856; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=REwJdNLpUSSYf5m0HtJFySqmVj7rd/xqgP8lXEFCOCBK17xwx2YVelWSWOd1YV38Th
         yRK7Gnv5h6h+39Y0kG1kMU8VtFB33WZuGLHrJPA0WTVCjemMpUl5jMSkUyjMl0vXw4et
         9lOSry0kv6Nbvgd1DL//ixtaMSxa/3cY9KTaQCUUo765W7NhJw/LxP+pzhY38sLjlEzV
         Z6OyVsocwWbOG4thH2NYxWtev56yVkrBDuP0hcztX/4sdNOETYPBFTi9YXmH2+6P1d0r
         MEFwewzzfla3n5A+8cKqS7uq4aJJ9W+HBQ74t2jRoHYt18068kuGul/WkIeXAMr0xqFf
         LsJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262056; x=1796866856;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h4+iPZtIXXZCNUyFh2r+pRI8mthJn+JPBk2mhunvXI0=;
        b=wjyTKR20RiEXoZSwB04j3z3MeGMxaC1/MsbAvZhj84wizINvouLyqNmQH8nrAQnrF3
         jt8uWNsMLb6FqXh31rgID7tS2lxb/0PL0d06n6SZtScoPvtVbuNwSKdJJrIwkBN50OkS
         a7Fl5GmH2SzRDh+J+CtR3A95gfee0/gQCKdJmvHtDKi1ACwaSTm7OhROujOrwR5ePmHs
         lWrZ8N33kxYtejvYVJADyCJpMsKUGFGc4cFi/OCxL3sDf3Y9G1pSRnDbR2L98cDaeIZh
         MQsQaTD7a6ko++YmZdKyPouu6zeo0VPHQTNDa+5tEdwzW6uGRXXX0N6qCmyF0xoNBWJF
         GnUA==
X-Gm-Message-State: APuU4Z+8KHmAmaWyi7H3+xaDnHar5VYREebtbXk7GzdQC91hF+RPKchP
	QdFWhKJUmu5puVnkUBdOhZGFYIzB9zsVShgYjC4PUq1TO7Jq9XcB6I9mM9DYwKH4JDiSj4bnHMU
	Ds3lLPQgpNHc+prHETeH4GDmHKZCOItXSfEC5T+0=
X-Gm-Gg: AZFdTZfkm10IK0uLGn2wtqEDKX6xSth2JF68XjuvYOQ4Wlri5Dn49t4+Vn7VaBiSklW
	p2bQznUqx8YanQV/AYSd38aqJYY7k2MKcuqyCAfnNvI/V8jOl7KYjqups7zaNZbFeFkbgHu77qE
	hXPG7GVicIJ01mjFzMf+R1rJ1UAloPopS4Lzn/hbTCBmdVXgyjDXjtcPlotxqWpxHEj6ckphsRS
	UDI23w+jTekohvPZtKyHYV5kngQexjkpVUPc2ykoKSkgyxoNPTN76rn52xhll2eJsTbgKArDV9r
	gshgdiXL33iOIe1E3+ATPTtlQ7qyrMSbZAftm5o80nzJiAq1DzQQAfkYbOCpz46l1WaItiK3phm
	MZM9BvR/gc3UTPqZWKQzu0aTKiZT6gP780hnfSlXiAPCjM0JrXyya47RWficxqj+EU6qZlU4mqa
	UTz0EU5f9K+XS+A+DkkckZqnWcwjTKqJWY94Dg0tdQF8h86XuELQs=
X-Received: by 2002:a05:7023:e42:20b0:143:89a6:9e9d with SMTP id
 a92af1059eb24-1b5cfbc264dmr134016c88.5.1796262055052; Wed, 02 Dec 2026
 17:40:55 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124020814.1679635-1-jrhilke@google.com> <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
In-Reply-To: <DN4PI3EAYYBF.NM3BHJ2OYRDG@google.com>
From: Josh Hilke <jrhilke@google.com>
Date: Wed, 2 Dec 2026 17:40:40 -0800
X-Gm-Features: Aa3M54oTrvZut7IPEXBA1NrqykNMkLT3H0-8aqEFPtBvBLpMKSjsccZCNFO5mwc
Message-ID: <CAAdrzjuhXwrs0NTFexN9KvicKKLtHuvK=+rpFYbLtGT6y-8Fiw@mail.gmail.com>
Subject: Re: [PATCH] vfio: selftests: Add NVMe driver
To: David Matlack <dmatlack@google.com>, Josh Hilke <jrhilke@google.com>, 
	Alex Williamson <alex@shazbot.org>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 25, 2026 at 4:12 PM David Matlack <dmatlack@google.com> wrote:
>
> memcpy_start() is supposed to kick off @count memcpy operations, i.e.
> @count DMA reads of @src and @count DMA writes to @dst. This only reads
> @src once. Please do @count writes from @src as well. e.g. keep the
> first write and the wait for it, and then queue the other @count - 1
> writes along with the @count reads. Once the first write completes, the
> blocks already hold @src, and the other writes store the same data, so
> the reads see @src no matter what order the controller runs them in.
>
> Note that max_memcpy_count will need to account for the extra commands
> (2 * @count - 1 in flight instead of @count).
>
> One possible concern with this is SSD wear. memcpy_storm would write
> around max_memcpy_count * max_memcpy_size (several GiB) per run on a real
> SSD, for each IOMMU mode. That's probably fine on datacenter drives, but
> I'm curious what you think.

I'll update the driver to do @count writes in v2.

SSD wear will only be an issue someone's running vfio_pci_driver_test
in a continuous integration loop. It shouldn't be a problem for
occasional manual runs.

- Josh Hilke
