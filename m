Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034784;
	b=rOZ4ImOZ/Z5Mij2LiTVNAUI+8XUZdHz3dd5h67JP0w2u5D5FMo/3P1gKxJF4HIJl9AwZ
	 1t8KdN6mm9BW2cWpORmcfOjHlb+MuLMXTZFRoFv8C2OZ39BSEPjmyqrUWf4URfh7upuKd
	 9T3i+4kp6Tnmzhg2y1mvMikrhtgB5wYf54hggoCH7GOcblfZN6kGd9vaiQyDf5m38kkoq
	 jNbLYlkrWGTZhzeJ0mIebvdPou6p43vB8BAkHR4lELBV+Hp/TizUSaBEIMY3CGixEJGUH
	 OontalM1QFe2mQElM5Vsyxqrn5tF1670bOnmox0mmGPThtHT3g6YH673/+rLxTjQnKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VR5AVeGQUp+6U7v1Wu+mjbClurjElRrChkXYz/K+Kds=;
	b=QmOCxUxONNG5x+zqOG9A/+pKnY4DATqumQaGWcQ+N8o30jQrh6sdNmCJxaQYFxk1gNoA
	 f8NQ60kItHXsZXVtpoKfrZM24SxTTZsoTM6UinoYCNaI+4aoEWKIqAykGF5jfJSceY5Wi
	 ubFWuDoAq1TEchxUFuCRvTWI4MvzUoeICEVoEqQhhzAD0j1yhWq3aMswAdmefAngB5OD3
	 4HyDI6ez755G6tk7qZD8s+n7F44aqWEytt6jovkr/fJRLi+6ltOIhDONR/ib8UmQCFA1N
	 SDtouAXxIZJBo0rPrEdqHPqTb20uqtFYGAvY9vwccsUWroRpMkZ9mA+v1wpnEFQ4bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beiwRvkl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B6606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 00:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beiwRvkl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2709C1F00936;
	Sat, 12 Dec 2026 00:19:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797034783;
	bh=VR5AVeGQUp+6U7v1Wu+mjbClurjElRrChkXYz/K+Kds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=beiwRvklqWXvwMg5cAi97kiulbX34hNBTpJD4RnsOCp24RjNlN2CHmaShPcMFflQR
	 2V+52QjYDKSzeXHbkiUJ6ScKmOeeuz3j/KJaKtFXq9DdKLwSnltRigs4iT1ND6Smb0
	 5qJYYpNCBUAuxRZTpLUaSWflIQx0V3OCQ50U8iJN6CjVke9ock4ziqhxD4DPN4cO1A
	 5NGcOdjx/ZoAhUcWwZHuIiEZ2H1oNkt5vnvetaVWKZSg5DE+hGmpasHos7lHZ0Y65h
	 q4Vvy1Olbw26l+X2j6Jr78jfj6K+FDrAve3fJRGGdzBsi62HdMmq1+lCfPUpZ4r0Ka
	 foAZSwjWkh6sA==
From: Will Deacon <will@kernel.org>
To: Julien Thierry <julien.thierry.kdev@gmail.com>,
	Mika Tammi <mikatammi@gmail.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	kvm@vger.kernel.org
Subject: Re: [PATCH kvmtool] Use %llu instead of %Lu (for musl compatibility)
Date: Sat, 12 Dec 2026 00:19:34 +0000
Message-ID: <179703343649.1657676.17824429236259006304.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128114931.68152-1-mikatammi@gmail.com>
References: <20261128114931.68152-1-mikatammi@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Sat, 28 Nov 2026 12:49:31 +0100, Mika Tammi wrote:
> The C standard defines the L length modifier only for floating-point
> conversions. glibc's printf() treats %Lu as %llu, but musl's fails at
> it, and the message ends where the number should be. With musl, the
> line that lkvm prints when it starts a guest stops after "-m":
> 
>   Info: # lkvm run -k /guest/Image -m
> 
> [...]

Applied to kvmtool (master), thanks!

[1/1] Use %llu instead of %Lu (for musl compatibility)
      https://git.kernel.org/will/kvmtool/c/c4dc11ebbeb5

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
