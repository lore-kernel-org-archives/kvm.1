Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322845;
	b=tNJ2IZGiZxv8MG2kdZqABs7oLX80WjE4hB4c+WtxldJKsgA5fa1WG7KGCNwhEZYnRBwX
	 t4vn4i/M6UWw88sqmuxKV2E989PUDVDZs5TKqViOW9vMRVAP8oUqlJx4lcqG5Iaca6gL2
	 F/mywTYMtxxpTgGgsHYMFYZ9QxFCVYO6UGDAA9r0M9egIprWnPzQuuLnWQOJyMEgcuQDU
	 1n7cRoJ2qZECWzKG9OVmZFwZPZp4jEQaCwcm34oQZnm9uZQnUSCw71ciPcwkR5PS7baSi
	 g3af/Pomel7lIv11aTKdHhHr8+aVssq0tRdA5/vtzpLLRUqQ41YckdKuXHEtQPoILTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
	b=AnoGqZS20enKQ37QX5RMjzUcpH3QoOiJxF7cfI9KOjiX1dSeaA18Q2+YfWpV7k3z6Ozx
	 DtmyZ6f3un99Q7WRwnT+Y2CE4JgIMUZIGQe6gbjkJ0nUUPdBv8CrKzecbBAgLHtbpdbSw
	 vbA9INLkensQ5XM8rhF5E1NQWhYDuJ4gGPzrEQ3fH0GjGuRSarsSBDvSzx39h4ao/eTdS
	 l+aOvtNw/s29rqgo0IlWIj4qgCf2fY1xeq2bRFCEX8RWl3zbL5abLcaTf1fV92EEHTBAT
	 oF6Z08bUx2lZbhANaNb/enkfyhYYezy3YI4pCs6BTEt01sJgbq2+Tm4xo+AOaDBdjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C08606A332
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 18:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C08606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QrmgD8dL
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71be386bb06so82874eaf.1
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 10:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=QrmgD8dLL8Fl1nuD4591NJWi+CHp0pDIHb+7W3txCTYLaXEm8hL2sicUl7hDT2g4qx
         lvQlBTE/OQSPx0UFst5muOO8Q1qK5zk3eyUmOZNEKn55XEeMKqREu8efmlFr2tXNkeb1
         lvhALg+OkYCbqPOwaOq86qMkSxCVPDnzBcLuoM3fOa2Vh5v5e1M6+aHOe8f1VUARfWuV
         VK7RMmNveD/ydQHT4teA0kdPxEb9Doct4/sCKmeysTn3XxBA1G/jLh9JgDvRDwJaJ7W8
         /nh1JrHb6RFgt+ktxuM81YPIYumQRu2Dv11pvTQ+JuLn2y5cS5lm/0nJXvwCBO4F2VsB
         6hUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=ixTut2PyNRGgSTaEooimrqLx1/H3wBDpxMRrhEKqMdAkjrqoA7XD/VOFAU2ybA7WtT
         qeH8DSGuhSuUtK8qhmjtzuBItUt9ChwMEqwiHrkdrTnLGlS/hG5VvGiyhD7ZDpdz52Av
         bgG7+OFu8Fdh09E/TBVsUHQV5Yq5rZK/dYByYSVd0vS7NEVPos29v0v9W2tEXiesm3Bx
         jXsAhP8MT9yvRpI4J/GZIIUoBEDUOh7+2r1XsYMZqiz05agfhyYInuSmC3LVerAUhh+Q
         1+nRdfPNlRRtEJbbxZEo9T9qUglYFguTozBfxoMkC4uzE0s/29h67zTyi5cai0sz0aTj
         WU/w==
X-Forwarded-Encrypted: i=1; AL+hErE5wOTdzrsj+Ibx8RXDX4Y8yo3Q+Ekn6kP0s3+zpTbSMuGX1SuVEeiCN/QJJgthOQ0iDGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9z2n0E8fTpnbn2DC5nInjQTlRYN9Jwb/d/J24MgQ1j4BY4RFIP
	igDwaNRsw8faUfP3bINpYpZBnsrE3yAoczEsF9jsDiJkQGb9F/P2ItJ7JxLUihZTzb/2gG1PiHE
	1xHVnH6GyTDN+yOkY62r9MLPSrw==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.
