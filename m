Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797368013;
	b=TfsPiIyLy0V6n4N4orbJj5zmUAaYqRm9gdOwD//vQsIegyrzReAbZZRu9bNucrTcfjiH
	 NmqHh6rNBIpNgrUyK3xqBP5G5C6gFNa68jZCRW2OHNAtqrt8JpxhhCsnNO3fgnx/b0dfu
	 ajep+FX9UTgNWlg6CHiPwYjhqmn6W4rc4y8huHM/dzNzYD7CyVyT62UbJhZgVpxZ0PNES
	 w0YmeSkLiq/0N3wQRYF23a4jD/i25E9xWDXrl+fOl4AVVDoPNkaUn6mgYPkFII1nHnQEn
	 u1GH2Y+goGCBCZnefJx7DCKLMZ6GkLhfH4lRkDX53gyCTJRAM1v0KT2VJdHD1vm6UJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
	b=x9IHKgpYLcUPbrAnwso1LR1newW0h0DRqv7THTgGPxnNj1k9GfnmPs+MTnhXSUKFMImX
	 Sj+a2PGTyKrefhKKLCybx7BLQczL2NWNmjeGdw4baJ2IApanRIEG2Bl9gt0p/oDxq1byx
	 kZ5v8zyPkJHNohA6mltQ+X5T5YHhLC2EMTkdS7tePp1yWrmnri24OxKAefQNpSQqcUciN
	 V+t5/RYhJgNd5RUc/N559gL+gn55EfAYLxtTO3KgPOr2YTwpafnHhAOGjRI8LilVWU9jZ
	 53Jtp1qf5L7mKTgcfiPO+56K3Nl/nCDXSPyKtcMRDU0eEljNZI1ptuZq6fEEmx6cMAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dyaRnGrr;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEFD606A339
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEFD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dyaRnGrr
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-865fc59f032so1080258a34.1
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 12:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797368012; x=1797972812; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=dyaRnGrr5iu5SSsXmHqjpxOGfQqvTu4bitZN7fWlTP/xTE8nGXlL/LMIuUvzL5Uh0J
         /wsx9p0H09otCY0m2xzPm804G7iEQed0qP3zWnOLqjVRa540Qt6rL+5VZQh9+NAM97o3
         AqA5sJ24CsX8EWjxfeYCvCYvtoGRNpQnw8SWemcJD3qccnuKO5YcFtmIM8GFgckba/cM
         9u2hFNQYQPFrmQaIj8kEbyCxL63KzREAKkCaBK7JSgp9M601P+GDggTAYqWYbcMrgcTT
         huW+x8K0deeXgDT4DdB7+lau1NAf1Wp9m2ci4QJge+HNX6OujKKkRfr6YIFdfLVw7pow
         ThXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368012; x=1797972812;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgAb5TtrXRric0zDTb8bAWNJtTXE6HNlJURTZ6cvdUQ=;
        b=k1eW1d9ERDOGmpkgnB8XNl38n41IoeCPmJrnMrsjHgB4RHkhfWoHx7dE8E67CMJF3e
         CK5UEYpHbriJJgMm2OknRWdoSeyCDQg/j74onZBiFwkGeiOfrILCg8de7QKLGqEPbpqn
         SnWhVRz2A9lcCNQ7/qZ10m+ogqS5Fg6XdJRzjMeAIncwC/Xq1YurT2Z06bXJM4KCfVNu
         SYiHqlmg8+MSDrZXry0x1+m6/RYZchQc4THdiPnVi1b110mDrYfyjf7GZU3sddEu3OK5
         hPyIHi5bxZf1unK+t28/se3gWd9sIAAVHTsdlk00B8Usbn/Pypc4UNx4AjF3W5Ek9YDb
         a6og==
X-Forwarded-Encrypted: i=1; AL+hErELuWOIkz8PmlHr85WlQBfpZUuXyF5st1oXuzDXRzJnDiN8q6+5eo4sM1YrPqKsktq3PZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHglhWXBGYkjV88Bq2YLjLWwcLWneMbIMA7xtBUrN8JSJdTm4tB
	duulRiBb+0W2DGVKXr+XoS4+SFuswPd+qv7/15vzHTn4dgg7kMANDDlRIjVzXEFOOOEPJggYvKt
	QVxOsYYnSwVF81zRs1BG2OQwVTA==
X-Received: from iomg8.prod.google.com ([2002:a6b:7608:0:b0:9c7:a54b:cec3])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:338f:20b0:71b:bfbf:c524 with SMTP id 006d021491bc7-71f690b993cmr290193eaf.59.1797368011917;
 Tue, 15 Dec 2026 12:53:31 -0800 (PST)
Date: Tue, 15 Dec 2026 20:53:31 +0000
In-Reply-To: <86bj6nueww.wl-maz@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208230353.1005512-1-coltonlewis@google.com>
 <20261208230353.1005512-3-coltonlewis@google.com> <sashiko-outbox-257655@kernel.org>
 <o4p7kck3ikkkkjvaddysv4722wpizf2ehnylz7dsgyz6b6vco7@cumxvvedapgv>
 <20261209235357.2232994-1-coltonlewis@google.com> <86bj6nueww.wl-maz@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215205331.2438450-1-coltonlewis@google.com>
Subject: Re: [PATCH v4 2/2] KVM: arm64: nv: Avoid duplicate guest stage-2
 mapping entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Marc Zyngier <maz@kernel.org> writes:

> 3 appears to be the least wrong option, as it doesn't result in a
> DoS. You can always account for the memory allocated to the reverse
> map and nuke the whole MMU if it becomes too big (for some definition
> of big).

Thanks. In that case you can merge only patch 1.
