Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762338;
	b=OSZT6VcAobMAZz5VtsgrOix70/YBqJF6ipieXrSm9Zj44E3tweMnPK9diYK9ucOlcRAF
	 CzxvVZ8NYWpjDf6Nw2B5ezBvTv52uLpMEb+dmI95f2yqiTj/o/8f2oYFOJhLDgTgR+CZX
	 g+eNZOnh16Ckj8qE1Tk5kjdHN/QtdP6q2te7SP/5ZsU4sz2/P8oyhqyvzeSGtQyU8hUU/
	 hrzuCGCHhCLZfmb+Gw4bYMGszCbLpmJOUhCTgaLb5lbswk664C27zqpauI9hAP5koLHnU
	 PolbKeJI76wVIhIgq921RmWtlUh/KyqVZitWrybUi8Kjsg2ZxdLhhVwmHJQdUyVUedw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
	b=48+SQcWyvg2zr+hhi4gXOpRbleR+Siqrrg1ljimz4+X3xVQNcFeIqvTdeJKzUS/t7zX4
	 twp5dqvGdT6uGJ4RYGWjeC6RI5XAYESyYW1liR3OmlrjWBtLfAN9XSeoN9/EHke750jf+
	 KGV+M3p8PlK2tKVjpNEleYFx66nxhY8gLMRIDsqNfiXR+XM2cZP+1t18fZXsp3Jh1Ui6b
	 T0fmKwPvKCAn0oooXPDqjMzcLfcz3kpvxfyZTJVRi2pZNqBcLpOBJw9KLDIRG4wHaaXH3
	 YvtO0kmkFe4kRJNobPEGU4qVc06Gtr5QobTp1LoVpsTSjxqigzlS+V2rg+qJAr6S1ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2010F606A698
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 00:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2010F606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=HtxTutFw
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5864cc3a8beso5185631b6e.1
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 16:12:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762337; cv=none;
        d=google.com; s=arc-20260327;
        b=crd5S4FeFQp3Lv9LXB60lJn/xg3ru+hz1LnyhcZVKFNyH2U7vvRGeNSVT9lWFKZtAx
         4CfLUfh3wnRNYzYoxvAKLWE9fWGW/XvFR+4rjgXR4KUmHb8tbRFi0xDlO01YZvA8k16s
         S9MXkpvXYMrKcIkkLohh0mboj7nx47lnmoMxhSlULqoMGbjdlJmNuGgqYt4/s4dwvFaZ
         9+UccARLZW7hkPX3M0+3W+W4wirspOJQ65PfytDIKxiC9q6mWW9H5XIs7hT3rDcG0Srs
         uiF/JacZR4lCnMUqOpx3Kx0gSEWiRhnsnk/38xa693HvIBVgNguQIa+kTGRrDJFGC2NU
         EyrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        fh=QnEisz46EPvDB1jTrFOzZKx/OF3Op+zY4Wc+QjIEAyM=;
        b=ShvulSXaeH6wzV6V+JObb3JiD7MjJn8fj1rx3xg6A7jDS/2Aq8PMaTgT/u8z/nKv2P
         aOWZgUzBU8iqVTGWZebaqGMIL8uTgySJVePO4ts/F5PysW7KtCU/3dDwJxG+qQRdEy18
         BTBAP/KcPXUhum8Xgg0327DFW19OTxfTPclzqbaOHmZz4HqDawpPcrt0n+087r9ZcqmM
         MSnX/1Hmni1DG5JsddB3yB8yfdyAKAWngCECE0JrPe8WEY6O/BsDfL6eLVkhNjFNJJTB
         uBrHdeN4xoXRFTFz6ExsNt4Y33vr8kfpgr1VuRiKlUh2X02VjgS5aqfbohVJHRgtpk1Z
         XNRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762337; x=1799367137; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=HtxTutFwDqjP0CoQSeXX2MuBXioeh+UbUMW9ufZr0k6eJmE8w1hxnDcMjwciQsEj1F
         rl3yYtuY8mPGaj2lP/kyszHsrcyp22xgvrJEohrqSkNVqJoEUAmxCvs/2Kyrdlo/Rtlu
         v6rcRl5hVvlDIXrOFe/+GN3RS1kJVeULz/zo6QSzvYN5z3Zy8pSFOkjqewt7nLtzD1Vm
         Dnscd8y4jyYZo2oLSibaD8RxyNwj+5sOXiZhsDchvnC79fqhSiggGM3r6O6bG9ST4PXr
         KsIHNKG3iUnZkY5sMUVs6lAyIlGpPaRrYbCQmcVe4rdB5gw8wfP+kJFSGld4JwxMvbH0
         UcDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762337; x=1799367137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MB3Xl3LKTwvgpYLw2BhtOdEMtxgfLjBvH37nqxo2kN8=;
        b=djmhr/SAdcYXdaOkhhnjBPo/hb4xHJ21TT2VlzF/yKNOqjKWpV9S8WyZxRMdAewVAx
         4HUQSn/ru+DkNEvio5nqvXAqRC92rVbnkkErwFzgsdQzJXmL07NF0EhP4QkOVCgLfK3M
         X4jAlY79wJJA+YWtBrpGEbM1irvkQZP4NBkPZ2RiRyNclkLYwunwex54sMQHH/u/UjcD
         gknAipecJudC9AWuyO2L+cTGPLLTOELXb9sPVSA46JJRs38caXb4wR41+SGyTuGoC8pj
         9cyxviNLAGKnOl63wgoA/7r2OTo3eNlB7hwe1n15pShByfaHtwzOfKpmf3GcJqeRbUv6
         MjKA==
X-Forwarded-Encrypted: i=1; AL+hErHbYKjxyM81VjkDEDXaa/wnUEZeRBdgJN2YcsV7ItL3GgsOQhGCpVKPH+zhcYjRag8No94=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcsnYNUxXH/h0TnfTiKfuZh+E6I8nNl2TGp57oy9NkcW1CtI4U
	ZVx9rPR9UoRGebVmPuOpSfJsctcV/fkHIg8yPuv92pIj3BSgWf47GNkM2Ikptil4mmN8L0xgJ6v
	g0/JnVPOTWNZ0lsjFt0ornu+Sh4WeDWmKKGMz843+qw==
X-Gm-Gg: AZFdTZdwFGxOHBhWuwwRkl2fsxC/lMGzsKRk3xNOTX5QGZjwuUH0OFllaNDNQBI38zp
	vrdc9EP8ssfvGTHTpgSGV1QnTpyAymHTP82FS6Od2KAw+oOqyO+E3WsPFhm6NwXpxJzaxTgE9Jm
	q9RDLHxvt36EgHodCYJMKiSfaJR5bqZHE2Z51xTOMFp5PLhhtIDBxubrYaO36OVgbn2O2XNaG/m
	nLluRzRHKNq9jpRpb76dpcl8lXZpYMjZ1APcoXGKIb/+VF2O566rIv6tu56Jh/+1+c9KqHzDRaj
	w7mp66cBSfJxEPCeScw+hkKqDmZBt3t3kGWLA7RmsNxVx0xm5sZQD94BuYMWeO/wYiJHLOGRlzI
	ormmpn62o3YFpR+UgwfSg6EWvapE7mcngtBIJKoestgL4Khp+/0pBnn7TXgdO77G71+qW6I7Vv+
	7QhsyuPq9JSFtvCGwTrdA2CPcUk9UQ5Q6Gat2nDFiPKI1jIZnzUOd1f9Ttc0IVnbZFPPM7THk59
	3DeKZxMqKy2iKdkLvuHIlfL7KeldRFgF7NXBWRD3WSGp7/clp7RS8taruidlvTygg/lqis3U29b
	2QlpXH3w5t7DLEuuP+QTdwE=
X-Received: by 2002:a05:6808:178b:b0:4d6:9283:1dec with SMTP id
 5614622812f47-589a3972706mr27358758b6e.58.1798762337107; Thu, 31 Dec 2026
 16:12:17 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net>
 <20261125-tdx-guest-quote-poll-v4-1-d89f26854b88@flashbots.net> <ayybDtiCCcc2OATv@intel.com>
In-Reply-To: <ayybDtiCCcc2OATv@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:12:06 +0000
X-Gm-Features: Aa3M54rQQaTVePcCKqQSvNb1xfu1bg4OI1Xvl5WKKtCfTWCa3duwOUjG-pOfOK8
Message-ID: <CAKV3HMO0E=svZLoL7PTVHNzMkmyna6nXG_RTNNNLh5XjBhOeOQ@mail.gmail.com>
Subject: =?UTF-8?B?UmU6IFvwn5qoZXh0XSBSZTogW1BBVENIIHY0IDEvMl0gdmlydDogdGR4LWd1ZXN0OiBGaQ==?=
	=?UTF-8?B?eCB0aW1lb3V0IGRldGVjdGlvbiBpbiB3YWl0X2Zvcl9xdW90ZV9jb21wbGV0aW9uKCk=?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:09 -0800, Peter Fang wrote:
> This describes the problem by literally walking through the code and
> requires the reader to dive right into the source code. I wonder if this
> could be described more on a high level?

Yes. Is this better?

  The driver waits up to 30 seconds for a Quote. It returns the wrong
  result in two cases at the end of that wait:

  - The Quote is not ready after 30 seconds. The driver returns -EIO
    instead of -ETIMEDOUT. Before commit 0f409eaea53e ("virt: tdx-guest:
    Return error for GetQuote failures") it returned success with an
    empty Quote.

  - The Quote becomes ready during the last second. The driver returns
    -ETIMEDOUT and discards the Quote.

  The driver uses its loop counter to decide if the request timed out.
  Use the status of the request instead. If the request is still in
  flight when the wait ends, it timed out.
