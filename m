Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529645;
	b=PBjEKLx9HwpTfExTxWkkJHpAZswyTyRTE0tN1vTfVgQhO/EO1iQZ0EH1uM0ijiLGrHA/
	 cqWDJ4u6BT6YZNHrwyyLMZjwdKCaRCvyGV2qLe/uEIrZHZ8Mb99rIw05+6TaJO36E6t3F
	 GcwqI30YHs2SEZ3YNNPWB+M8Zo/sSSMyWGV2SYmhWdZRLSzJluC2V7H7leRhBigm9kJj1
	 hUdvDaAPvbihDzlzZ0GnUsk2RTvDt5mZzu0JOcvrcqbtKhcua1+1XZO0WMzHoQn328vAJ
	 2J6i2NoCEPwa2Sa+6TytEcPLKLJySl5o0AOw4TdIXg0w9xWKZlvehfDci0w+gUZ6FQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529645;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ymbN7F2yd5O72SkRVTj9rKqzdju6VWbpP/zTmw1D+h0=;
	b=foLmu8hofmDY6shp0xV3pZV9YlJNWOSq7TT+Z8Mh9FKRx/OKnfZOEZ4b05La6qtQVe5J
	 CzzD73KwsMOVexEurm7qZwrqrOrhQ7kaQdm6ajZs0WdufjVJ9W90J395PguOZZUSP/gCC
	 Nf7DVBr9qUo6K8kCsdrHUBcmmnIhKXxRXhn4D5S0yiRxMPjz9N9lrzZruUf5o9vnlJ71X
	 nPc9iX3yZPBdN1G22qQMRR6MD1iCIEh7D57NwlDqwupov/AtZgTbAFIRpF6kQ+m2sCwNk
	 3klRO+3zD6wdNCSbYR8GQKWZPVP6q8pprspIottKwIaUY1gUR4wK1D6MnKSC70G6B0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zamaudio.com;
	spf=pass smtp.mailfrom=zamaudio.com;
	dkim=pass header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=IaDRNBpq;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D3E606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 07:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=IaDRNBpq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zamaudio.com;
	s=protonmail; t=1798529642; x=1798788842;
	bh=ymbN7F2yd5O72SkRVTj9rKqzdju6VWbpP/zTmw1D+h0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=IaDRNBpqD9WDEeLVkzu7O12f7hQpEfnpgh82s/JAUHIr6EMhndwMAaAxZZJbI5lFd
	 9EsNuXo6IYRUGHl5+4Bx9z3+cQij1M6+sZTZNpijq/96o5R243z9h4gFh6FwfFwiZ+
	 dV064Cv9iGlv2bFIvBG0T0rpC5Bcb6bcW/R8qnSiHqpGc965bq+5mXOKjLE+th5u21
	 9zUVPhYMIi9gSsptdUzZKsV7HYA2vFFrzpmG7G7nvOxXUtiWUyxqz47LikGkhPkAP/
	 TSPZXHmrXT6DX02WE01Lr1SMPwxtnvFPGvlCIcwu1RR3BEFVjWTmiLCAcwr4NYOw03
	 +k8KBogxg2R0g==
Date: Tue, 29 Dec 2026 07:33:55 +0000
To: kvm@vger.kernel.org, pbonzini@redhat.com
From: Damien Zammit <damien@zamaudio.com>
Cc: seanjc@google.com, damien@zamaudio.com
Subject: [PATCH] x86/kvm/i8254: Fix kvm pit one-shot mode
Message-ID: <20261229073325.230206-1-damien@zamaudio.com>
Feedback-ID: 43209410:user:proton
X-Pm-Message-ID: 39d031ce867c86d174f8e264d37adf65dcce624b
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

According to the original 8254 spec (1987), the one-shot
output transitions from low to high at the end of the countdown.
That is, while counting, the output should be low.
This output logic is the same as for mode 0, so should be computed as such.

Signed-off-by: Damien Zammit <damien@zamaudio.com>
---
 arch/x86/kvm/i8254.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/arch/x86/kvm/i8254.c b/arch/x86/kvm/i8254.c
index 73a206a7824a..9233dc78aa3d 100644
--- a/arch/x86/kvm/i8254.c
+++ b/arch/x86/kvm/i8254.c
@@ -151,10 +151,8 @@ static int pit_get_out(struct kvm_pit *pit, int channe=
l)
 =09switch (c->mode) {
 =09default:
 =09case 0:
-=09=09out =3D (d >=3D c->count);
-=09=09break;
 =09case 1:
-=09=09out =3D (d < c->count);
+=09=09out =3D (d >=3D c->count);
 =09=09break;
 =09case 2:
 =09=09out =3D ((mod_64(d, c->count) =3D=3D 0) && (d !=3D 0));
--=20
2.47.3


