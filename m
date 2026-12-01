Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152673;
	b=WM4/o8o/iWc1y6g/BGQ0KgoXz+VTFgnRK2kbwm5zSOGdtyzaFQ8yZosVuLDX0dKtfOJn
	 81StemCCiwxTo2j5RbW1tsDtbSMD0GEXWghVID+OUeF1jAJiDnPU04rvLz0e89w7D0WMK
	 nY1MlVm18Q5kcyGVT+R7qloPveSGILFRw2BJCdozOhcwTfhtTsZaharZEeZCN8jsaZs6p
	 EfVrhiIL6Zue9W+tTnVr++z/VTOMz5ogz55nBZg1nSEM9N8kCEoAsaCpzM4NFFwbIKTj9
	 /R2Eus4H53FN3SGCm8zX1SiSKBgIbnVTjLHvtmF7rCx+9hMa4257/VFephCIPX5CKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152673;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Reply-To:From:To:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Feedback-ID:X-SES-Outgoing;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=yxLt0baERRNfLQRs+4Omf1uHIuYV0O7pguXBRCsThRq5l4fgxUvx60DNUybL4YhNvPpQ
	 mskfhHd2i1xvxcCvj7ahm46MXhoF0MDeTX0P1NjfKud9w1vszVzVYa3PdEMMgIqzdCvUN
	 Tox8rlbq/QVIsai+YUcfJMsq7HeKYV4j21IAAOFvDuYT2VLT/oqa0bsUL4UNLFxFSS3iZ
	 zpnfhKsYumPa0Kp/AFWTEYgJ4wiN8UQuAJ5p3I0WEb1Z3OChqQUfYk99sWtaQp+DJpvAU
	 5sc+mR9nf16LWLfOVp6b8U8UmFNCuGPl2kC7yXprOVQL/0WFAFabN/4M+cvX1xSOVSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ellebelle.com.au;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=Ma7BRDv6;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rO4sS0xs;
	arc=none smtp.remote-ip=54.240.8.81
Received: from a8-81.smtp-out.amazonses.com (a8-81.smtp-out.amazonses.com [54.240.8.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CB4606A31A
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 19:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ellebelle.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ellebelle.com.au header.i=@ellebelle.com.au header.a=rsa-sha256 header.s=kt3co6kucy4gs3ltu5eavzfgscaknibp header.b=Ma7BRDv6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rO4sS0xs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=kt3co6kucy4gs3ltu5eavzfgscaknibp; d=ellebelle.com.au;
	t=1796152672;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=Ma7BRDv6xZxTnjm4X+mbcqHInsRe3RaMnaVR91e2D9KQUI2FT6rVFUsazc6vP3Ai
	NdaExS2vq4dkvHYMY+uoaawmRdiguJz9dUCSvBjcz/CLjDnC/Cv7rz5eYjNNPw6SLxl
	lx+55Gbt7+I91em1OZjTwxyARfcx/KaosaObm9zu8GIIm8nXDmjNbyubqbKuXEPaJ2o
	fHz0VGoZmJ+/WS6/iVvH2eEpenDXxN8MoT/RbmD0fQfecJ7/sxyab0cov/BXhhJX3gZ
	ZB+OCxZON7TvGCu/Vk5fCix8lxQ9mjmnp6rLa4auyCOJu4vKD07ft78cFMR1g0d4EMs
	9hssClZviQ==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796152672;
	h=Reply-To:From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID;
	bh=Py1L7hdrzxQR3cq4eqqDNMxJa8/En1jzWgZUz591GDI=;
	b=rO4sS0xsHUkPVvq071TtrB/+Tzm2P54PQO7/NVXO0vsdueDy3i9SzKrBG7NF2CAJ
	LCN0MEETeZ5M4IaUSBZTH8IaGhui0TwrNp1pnwlFMnLywCz++JqJciIPbd3XEY79B1y
	V1T0dx1qe4YuM3//df7TswAnGj0dq1Tr5OGuzBk4=
Reply-To: account@financelimited.co.uk
From: TW - Finance <linda@ellebelle.com.au>
To: kvm@vger.kernel.org
Subject: Refund Update...
Date: Tue, 1 Dec 2026 19:17:52 +0000
Message-ID: <010001a2330abfba-4a3cd07c-aa64-49d1-aff0-c0ddd54f1a81-000000@email.amazonses.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Feedback-ID: ::1.us-east-1.irwIOCDiAcdB/X3yFhqxUMr+pKAOBuT5ojFT/KRr2Rk=:AmazonSES
X-SES-Outgoing: 2026.12.01-54.240.8.81

You are qualified for a refund of accumulated Trust Wallet gas fees. Contac=
t us for claims process. No claim or processing fees are required.
