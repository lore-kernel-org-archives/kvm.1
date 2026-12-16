Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396611;
	b=GmQnImIYUQgKKYahjBt0HzZBtqWQHhVU8eSBnU0AzqKZPE1uYeF6N0UBf0u3dRB5tuR/
	 iYVMRlt8CZ/nFx7HLP//AY/eVVJsgR8n5rhkp64NZwm86XJ7OLW/uafbh4DoPcV9GrJOp
	 nTo/2UhmQvePLWLH7k9cjw8fUF213Ti5QwcDo1YMswhFbqQ7UrcsXQLZASnCzcSg0C4Y0
	 JekUtXQjJRG3vaKVQFWTcnJf6ykxFg5NgtTWQ5KgRfBu7Cwf7qb0OvkLVb9x0lRgpSF2Q
	 99OVPVOR4/fZNsO946g6jj96QJQ5j/YFAG7eFJ3SeMPYZTMnAWy5GFNPqS5aB7c3Z3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Reply-To:Date:Mime-Version:X-Mailer:
	 Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
	b=jcgt3iAjcMDRhnFzd+wcbG0ibb08obn3eYK6dN5OKPB39nIF6XjSw5A3F8tik6oZVqbI
	 SmEqPFZX15wSeCkytIRBDJ7+o5nLKgx02zpFaqWxeOVcpEyb9cfNXV5YWjnSJecyTcU/r
	 uk/8+37MmG0q/BKvWZdwW9KlUW8g8+Ik0vZV89QiNveDex/b37kGkyO8IWWqefTe2XMO4
	 r6lLYhe3TlILt8NuIt1YaoK2vTrsFw0B7LHUv6zzR6q4mNpFiVHo7F9paW8vXMrPP6OeR
	 CrJwUViMh0S2E4DMZr4GN6kvkai62i5jrFYXUTptvCxieAxsjoAkwHtHjwB1Pgtm47A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kN++e/Wc";
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FA9606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 04:50:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18FA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kN++e/Wc
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f033dc37cfso16926285ad.0
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 20:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797396610; x=1798001410; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
        b=kN++e/WcNlqY+xnb6Wmsfevz2JtHS6vLnJUh3G9ZnvcMPIcv2slpWriV3s60WD3HZo
         cYtlnHEghyc/GC/3hx92+jqacb/M64BUf/DowH8up0BpRKGW3up4MVkeAvjYvLQUchxs
         oLn3Im95eWE0ouZwwF91/o4zUbetJRwdDNynjL90vqk7zJ0oWFl5GxqnPEbNUIEidzJs
         9wgMseWaNHN8vkaWeG/LdLtT8lNiXU0c96ND06+o27Y/udazOqpX4dLMXgn92sIXJ2QC
         jQp4LfElOMp4ronwl41R+JX5E6Zd8DodTv3D3MA/BFnQfHviZIBkHvIYmCRZ0GTYXssH
         oYdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797396610; x=1798001410;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :reply-to:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uH1CsBjYAoCCEkJRKgQ2GZVeAj6NGU/YrsarPghd6ZY=;
        b=bjAcS7JlvOv8arLEq8gwa81GUSNT8yC3ONmG0V2Z8vus1Nj44Uei6YqX4FHisgJYMH
         cRWuKGKoLFGxAkMR9akGVMWcGGGXhWHOSZx501HmbwnNId/jGEFdJC3+g2EVPS/KOYYh
         Sa6ZaHt0cEE7Oc5pL8sUAnQz0ppF2hcRHoMeRmJXuIzsBLYnbi/kTzthf88jksASyWPy
         c+DEAFFGOQAuIQCZEsRylmF9IQfekEiG5elgERojQNu04/2SBaEohTSrOdG367NeZIxF
         zRv6gnJMpwZIlxQ/Vxogz2+Qu4R9XhNUM6U6tw4/I4wfNU7qNyuQa+2iZCqfFXrY+hJs
         sKew==
X-Gm-Message-State: AB4q+uGK9xgw0C/vL2xXTmycCe1xEgaQoY96LdSTptvmL7zRvcYnr7RX
	fJ6LgSLpNlhWILh4TLYUiGrrp+U804+uHcUuH8dcm17aKYc2w1sa2U1LcvNitLAe+ZrmIKw1lpw
	QDj28Vg==
X-Received: from plgo4.prod.google.com ([2002:a17:902:d4c4:b0:2f0:3ff9:fe74])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:fdae:b0:2ea:19bc:2fe2
 with SMTP id d9443c01a7336-2f51f155041mr13249265ad.10.1797396610162; Tue, 15
 Dec 2026 20:50:10 -0800 (PST)
Reply-To: Sean Christopherson <seanjc@google.com>
Date: Tue, 15 Dec 2026 20:50:03 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216045003.68712-1-seanjc@google.com>
Subject: [ANNOUNCE] PUCK Agenda - 2026.12.16 - Game on!
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PUCK is on for tomorrow (today, for many of you).

It'll be the last PUCK instance of 2026 as I (and many others) will be (mostly)
offline next two weeks.
