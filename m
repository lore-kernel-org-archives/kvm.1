Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764651;
	b=A2lCvFfi5tJPcnXNxQyhzeICm46wF7S4djcS1iA7CvYXcnxoWmlIgJogHVUeazOfaYZK
	 0c9lMbzCqFaNkBgr9nLL0kS2SZV2XDbhVt9fU/EH5kECVuR52Fmzn6S8X7n2/yivPHIoB
	 tyFZVkCYOxsXuSp1cG0o8mZza7v/kXN4zg7tqZQpJaiy60hvE667wcckwmzCG3OHO644x
	 3o3JRdPxhhWSDSFhuhrtdNMkw3I1HoCxQbezHoZhDxQQCYLr1PCzGQybGAvDVEBy4Gize
	 oV5Ectl1gt36tihaQ3kczUUPe9N9RFiZQpEeNYR+/93j7VWlpqHaroNqE6Cc3/9We8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764651;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LL7pL4kd+hD3eKsyb0Ys1xucgwZiKgZcyu5PmrtTgdY=;
	b=JZSj3HT33KpTov8eXBWxw6yWRmi7U4981Pq9jN9PBA0Sov9YvjhMA55l9ryc3q06QaHw
	 aQTGnKRBoCD0ubXrdZCaUqp9Iz/B7xG9Yehxh43WDP50qY2zf5jPicDOJlqbppD6n5KSF
	 UwY6F5V+IY4iuWa5n6YishOlhinTeNcuscv6YYYw0tyQdJ6KNUsXtSb9V8IoPWjcY4Q3m
	 H8LsB0J3xnqI+QedVoUmQikTbF2AmxEElr2fDWWIPCmO6bTPjy8SXgXx1pfbU4L1N0+/4
	 FMyVHUcV2RaCRMvZ+58XbkLYXsVGAlNC+2pRVXMZHqBbD3I7ngo/dgWkdtteK95GMhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL9eVoif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003A6606A339;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gL9eVoif
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797764650;
	b=cN/2SeLH6vELxqbNhITO6Cy2rPTyG0BgC+DYi392Mwpq1Woij59O7q3pNupEBhcfcY8V
	 Xto9vNiHDAMG5VMylqvelJKmvhtM+NC0KafDt92vt0pItsXGCoTC8ptVt1AycXlYFwymW
	 cXsbPkPZwBJ07Evghk+EjmFL+xAaNoDWug7fdU2w0rV/I4982MXNCIpAH66Awl7QGeXbr
	 tJuOZrrX2ZxKy6UGjvJ9jL8wZtT28DVtJ5UQGQ2ly23XpgZbHI62IrXyZ7I2SQbCL6w9d
	 4xkscktG7CFFOXK1I10oPNH1/C9Adk6a/msu+fV7MjW2ono5fxc+iz6HUWKlo5GPR5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LL7pL4kd+hD3eKsyb0Ys1xucgwZiKgZcyu5PmrtTgdY=;
	b=QDTQlLQfxYdGIm45Z9CoEPJGkbYhytj7P/znpsWzjQygJuNQ321TtXMHb3GmIgP+IKSK
	 omU7JTOlztitPl3AXs6n6za5aj5E+WX7+cbSvBb7jDfp5aXl2tzS9D20UwbaRVkj4/p4U
	 y76yHTq26EorbZ9EWJ3kSwDonJeYMZY5ks58urrBy/YOT9giwc0248letCuoEh4/HbHnq
	 9kpLWaDDXtsw16j1DvSS1UPkq5mrFWIYenWgaaM1ymG7HsKyZhfZnQ5kk+f66XwNR8NFA
	 eL+gfRfdSsqBeYQYFud2jynTEGje9AG4nQDsvNKHee2uiWVC85NH9DZTPB8lRefr4Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 67BCF1F000DB;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764650;
	bh=LL7pL4kd+hD3eKsyb0Ys1xucgwZiKgZcyu5PmrtTgdY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gL9eVoifIa/Y75dDF/pHwTgEWCRN4iTrvEThqpzMjmWGBsJJDbzTJyJL+WUOd/GTb
	 yjHjLVHJzao8FYQ5BkOH+i3JSBuunjFNa1610bSCchzhh3vWbDxxdf+Ua1K2zYv+WC
	 yAP3zYDQHrHFz5/vtXJM4SKRjtyvtEZC7PitQAHNNyEcwlRta7Phc028NulBGT25EH
	 wi0Bwbn7/xdxKLPOVmlWLw5dDicVd5GziIESkNV+c8GOMw3rA5m6taOHHeYw5WU4pW
	 ZgxhL3u9CmxoV90etiJ7GVm3pbCbmew+NviUX84Lb4FL6z2W9gqHDcfHDbtUn3eSGc
	 ZB6Q3BIuORgUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9BD455C77;
	Sun, 20 Dec 2026 11:04:09 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Sun, 20 Dec 2026 13:04:08 +0200
Subject: [PATCH 2/3] KVM: x86: Don't read the destination of SLDT and STR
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
Message-Id: <20261220-kvm-emulate-store-sreg-v1-2-60d4c67cf162@ahmedabdelfattah.dev>
References: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
In-Reply-To: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Nadav Amit <nadav.amit@gmail.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797764648; l=1382;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=EET4I0Hljk+TgtbNDiy66cEmsKCzVrjNXtWVI7f7l6k=;
 b=nLqU3ly0aR5/UE5xqoo+YA7IH9R+fp3Qc/M7cdSIgbvhtx+EwwMQMqFAy/0Fx7QX8SAfhL4tP
 faB05aKDSepB0woRpshU/cpSn5SBUqFHOu8vNz/95KHDsDuxNtaw9v1
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Mark SLDT and STR as Mov in the emulator's opcode table, so that the
emulator writes their destination without reading it first.

Without Mov, x86_emulate_insn() reads a memory destination using the
operand size, i.e. four or eight bytes, before em_store_sreg() limits the
store to two bytes.  If the 16-bit destination is the last two bytes of a
page and the next page isn't present, the emulator injects a #PF that the
CPU doesn't raise, and an MMIO destination gets read before it is written.
MOV from a segment register and SMSW, which also only write their
destination, are already marked Mov.

Fixes: dd307d017b44 ("KVM: x86: emulate sldt and str")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/emulate.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
index a31b2ab4c557..6888d8f3ec90 100644
--- a/arch/x86/kvm/emulate.c
+++ b/arch/x86/kvm/emulate.c
@@ -4082,8 +4082,8 @@ static const struct opcode group5[] = {
 };
 
 static const struct opcode group6[] = {
-	II(Prot | DstMem,	   em_sldt, sldt),
-	II(Prot | DstMem,	   em_str, str),
+	II(Prot | DstMem | Mov,	   em_sldt, sldt),
+	II(Prot | DstMem | Mov,	   em_str, str),
 	II(Prot | Priv | SrcMem16, em_lldt, lldt),
 	II(Prot | Priv | SrcMem16, em_ltr, ltr),
 	N, N, N, N,

-- 
2.55.0


