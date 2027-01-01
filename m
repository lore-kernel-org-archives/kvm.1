Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798840464;
	b=muHK4/IgI/5bE6QRfMthh1O0UpLxjCnRPHs+5Vkm1aTFVk5VRoFmZ5pZB9vd8VQyasD9
	 X80mUjdRvQdnDudXUPS8eebPsutApYx9InlxbpzsmKX4vD5AdMI4bCJ4AGDJMFcZWZ5b5
	 vdbbhxtZu3sfYppXmv3w9S51Hjh7PMLHjQWYx7PtE62ZzqW7jyf4xqcmE/jx79elWhU2X
	 eTOoY7GxNNm/7thNQ+d5/1Jf8eoiJ3ungzFWotEF/kONfK2h6bwrgiyQRVVMawTaUqgfU
	 LtNmP/PDt3JPUYaoVP5NAIT5zRwhP20mW+uPXvQSP3hoPWXFawCNpJ7ve+LiLVclvsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840464;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tJGma4lLTx3jdGRM28S1cMBBzRemCJptScU8g6yd9Fc=;
	b=U+DAtyC+vIWCPWs5etYA1aRv+MnzZ6P5K/tBTAoDL4nkF3sH/50CaaxfRVqOgK5aDeem
	 gH/SSNhg5pM+Yjd+S1qVsJDvT3f91By4z0Ox2o/ryETVfDVKjx2DZlc5jQB8ktWcqxO4Z
	 oW3bBYLKwLFRY8dR13Xp85Wycu0hXW3uGutz4KzxwOgmND0Gf1IFm5HjBhCtnZ5t5YWH5
	 EGhfgCayqhpuG//q/ZfBRQ+1XBXy2QMuCtYCv1x6UuvtWGCCS17Fh8E+2VvifRoaXsVKB
	 8x3p0Wvg0dciLEiiu3tFMvYo5Rs0k+q2fhT13DEDIUVaH6h/Rfk8ZuWb9e6Mxy9By/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zamaudio.com;
	spf=pass smtp.mailfrom=zamaudio.com;
	dkim=pass header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=Rx8d7j3h;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E3E606A31F
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 21:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zamaudio.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zamaudio.com header.i=@zamaudio.com header.a=rsa-sha256 header.s=protonmail header.b=Rx8d7j3h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=zamaudio.com;
	s=protonmail; t=1798840461; x=1799099661;
	bh=tJGma4lLTx3jdGRM28S1cMBBzRemCJptScU8g6yd9Fc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Rx8d7j3hSEECnKjj3B6cltYaiUt/3KSOmla8ZblQTgqheGJkKm2sFNaFbz3UpTSfm
	 kJtDpaFrC8SKnjin1RTBiqsn3hxms5Xtl733s4H0lqENcaDi9/s3oZ69pEFsj8wXxK
	 8cMcSBXLsL7M01eFC8cpJkwjwcDC4zvIqZBtLJcE0V4vnDPeHJwrQRajSPArH9Qa+b
	 kvKCSBFPtIye1JSiW/XVV0K7O/IPQnL3LSbLSmVJUg2pKmjhTAT8/Y28WKxR7WdCym
	 W4xQzFm0AVZx4ZZCt9YEgP/92VDgt6ZezgbfMSLLvjZXZ3s4eUpQfH13rfqsr0py3z
	 WH3aN7bdlGFDA==
Date: Fri, 01 Jan 2027 21:54:15 +0000
To: damien@zamaudio.com
From: Damien Zammit <damien@zamaudio.com>
Cc: kvm@vger.kernel.org, pbonzini@redhat.com, seanjc@google.com
Subject: [PATCH v2] x86/kvm/i8254: Fix kvm pit one-shot mode
Message-ID: <20270101215357.283295-1-damien@zamaudio.com>
In-Reply-To: <20261229073325.230206-1-damien@zamaudio.com>
References: <20261229073325.230206-1-damien@zamaudio.com>
Feedback-ID: 43209410:user:proton
X-Pm-Message-ID: 32ba1409f3b664443dd51e5b0388d5fb971254ca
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

Also, in one-shot mode, loading the timer value should not initiate the
countdown until the gate has a rising edge.  Therefore, in mode 1,
setting the .count_load_time to the start of boot (0) during pit_load_count=
()
has the desired effect of computing output for a pre-expired timer until ga=
te
triggers a countdown to start.

Signed-off-by: Damien Zammit <damien@zamaudio.com>
---
 arch/x86/kvm/i8254.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/i8254.c b/arch/x86/kvm/i8254.c
index 73a206a7824a..ff757b5adf9a 100644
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
@@ -378,7 +376,19 @@ static void pit_load_count(struct kvm_pit *pit, int ch=
annel, u32 val)
 =09ps->channels[channel].count =3D val;
=20
 =09if (channel !=3D 0) {
-=09=09ps->channels[channel].count_load_time =3D ktime_get();
+=09=09if (ps->channels[channel].mode =3D=3D 1) {
+=09=09=09/*
+=09=09=09 * Don't start counting immediately for one-shot.
+=09=09=09 * Set the initial count_load_time to 0 so the output is computed=
 on
+=09=09=09 * a pre-expired timer until the gate triggers it to start counti=
ng.
+=09=09=09 */
+=09=09=09ps->channels[channel].count_load_time =3D 0;
+=09=09} else {
+=09=09=09/*
+=09=09=09 * All other timer modes start counting immediately.
+=09=09=09 */
+=09=09=09ps->channels[channel].count_load_time =3D ktime_get();
+=09=09}
 =09=09return;
 =09}
=20
--=20
2.47.3


