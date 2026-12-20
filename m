Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764650;
	b=5axAKyhatqi9OpDK3SpQDPi4lcAcTQgjkuAdX4NZfTDqCzybIMHrB+RGEOw52Wb/DDPH
	 vsVwi6I7sqCa+PJ1wGfY3ZYrnyMk9+iVB84WVKGE1mlLft6GjpU76IwUX7TjnnZeYb8Hm
	 2QjRvChileHclDGGQL2xSLQNCLMjoWW8u2pay0yWloMvIPGZoF37trdo5xaMefEjAVsEq
	 caskXbse8YGm57SQNJ3bnIEOeBwJ7qWt6QVGCdzOpnuRnmMu9qeA7YtyZRrvyLhDS/4Cz
	 yXq1jSnPt75UKZfhjhTxPwS9gp7aJkn6lE15hRI/s4SynhB6JkzXk2QTF9BoGs8VbOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764650;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BW2qrX+SWvT0qyrA11M/zVNEXDzcGny+QI4Ur3UhFo4=;
	b=BWfROrGv5b0KP7iCfYtIdF/uUbLUA5bzFijCLxvtj2rR51sPMOe3yz1eap2DfAe2tF8e
	 px/dpSmmkY9JhwJJSqvpfkgw+leY5aDBuhSIGHJ55qq4qoKJv97/Q/J5TwYHqgDUJJr83
	 kzW16TE66EuHg/6PPMEN5U/40Kv2AxoQArUb/8C9sDdSm8JoNRUqFXa0FjVEFW3y7K/nX
	 ZJfcC7cdJgoITSYJF4C2tEnUz4MNhRVd2G94GsMQ8XUtc08ppTEuwtPmEfer7vLEqvXQ3
	 CDdDZl3U42wc6x2zuBfaBgoKvu6ZDfOAND1Ctk/XQeAtW54PNKelDKrNDoHskSIV45w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvFjjvFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED58606A334;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvFjjvFB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797764650;
	b=NTYTVjolyQnPVOKQwj5PCRxmzkNqds3hBtCev3Jb0oFcD+nw9wXlw7DB1SNu0Or7nxpF
	 nsm356sYqfnWFYNEwGejnru8tP3wSgPNJU6GHHva3YTt3+S+0n5VDRu5F0yZ309slsUP2
	 ArYXkNHCJia3G2wkMFfWWPAlG8OjihxrIGMyxj9bwHalfVT13qlKVqWPmrYty+NxNE+nC
	 l7sCLlpKg4tzagyDLR3QZ6xkJrjxHVGZKLFhkbcdeUYmBiMkusabWGUE6l2rPBh1uBrr4
	 XJvHw50XAUzrk2fSJa9Bpv8m18CDhQPjxxfJAgonTl+/oykZJV0cYqxW1CrK3c3pvTg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764650;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BW2qrX+SWvT0qyrA11M/zVNEXDzcGny+QI4Ur3UhFo4=;
	b=jQQlKwcK1rFKDcJBemBfCI3kLrOOBVan0bCaxhqQosNhH2f9PgtA8SOyG5ipFxwd9HDV
	 Uth8lUxR7tuhETjC0NPVDaGpsK4FOvlhppJE5Pq/TNLb7GCpvpdLiZdf3IOe/XymIUl6a
	 E8hRmL42sAIKQSxY22zFucE8UsbzxCnnqHo9mqquoFYE4Eip6Q8wAoIPQ14BotUkyTjiH
	 dGDe45SVZNFXF5lfgWZ6vUHjKroEAom5b+aAsiSxStCPfwv20aa4Dlo3HPIR2GVoRoc/5
	 A4PJFTdv3PCFMTXy1tozMXLZQeTYc+NUBnDUj6Pa0NHoa1pu8b67XrXA2m43up32YzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2DE621F000DA;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764650;
	bh=BW2qrX+SWvT0qyrA11M/zVNEXDzcGny+QI4Ur3UhFo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YvFjjvFBAjrZIyLJ1eenUOccmKlQCsTVnz8jNyat7YXzLL8YetQW8CVzpvgUyG/Kn
	 raZmOjp70b6wzYhryB/+3zxyQnrPU0bJ5R0JT09pqeC6fBRF+FHIXU8jtJaMsxkBWw
	 qTaDUq5A5oCsHhbTNJVKgVXsPObmEcw27zGEO1DrQQ7QfZ6UsiPNL0cVsiKFNek3DX
	 gh2V1+FHi62In62QkC9Llyxh6PzABBJ+DH/o9S9o8sF1hcpxSEfyyRMQSmSRxmrG83
	 VhjyjrY1N2LDmVCOo8mgeccH1DgHs6zoklB75dWfl3eTtZMs1ONBENqvlNtx1PB+SL
	 zUewyuYE6YeJQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B006C55C6F;
	Sun, 20 Dec 2026 11:04:09 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Sun, 20 Dec 2026 13:04:07 +0200
Subject: [PATCH 1/3] KVM: x86: Store 16 bits for MOV/SLDT/STR to memory,
 even with REX.W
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
Message-Id: <20261220-kvm-emulate-store-sreg-v1-1-60d4c67cf162@ahmedabdelfattah.dev>
References: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
In-Reply-To: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Nadav Amit <nadav.amit@gmail.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797764648; l=1869;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=amLY4HtfWSGmry4Kz3uG1qhnt28nguew6OcfJfzLv3E=;
 b=sjFfNuErCXdFLKXWeJ6S/y6ABzCfrbvDetTB7NX4Kctua7li9CdA8J/i4F4GFuzrc1F1nqUvZ
 EhcSxb+Kle+BOjuceFaySUQ5SuUNE01epyjSazzPoZFGsepyDJq8TEP
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Make em_store_sreg() store two bytes whenever the destination is memory,
not only when the operand size is 32 bits.

The memory forms of MOV from a segment register, SLDT and STR always store
a 16-bit selector.  With REX.W, the operand size is 64 bits, and KVM writes
the zero-extended selector as a quadword, overwriting the six bytes that
follow the operand.  The SDM gives a 16-bit memory operand for all three:
"REX.W + 8C /r  MOV r64/m16, Sreg", "If the destination is memory and
operand size is 64, SLDT will write the 16-bit selector to memory as a
16-bit quantity, regardless of the operand size", and for STR in 64-bit
mode, "The size of the memory operand is fixed at 16 bits."  A Kaby Lake
CPU stores two bytes for all three.  em_smsw() already handles SMSW this
way.

KVM emulates SLDT and STR when it emulates UMIP, i.e. when the guest sets
CR4.UMIP on an Intel CPU without UMIP, and emulates MOV from a segment
register when the destination is MMIO or a write-protected page.  Found by
inspection; Linux's store_ldt() doesn't use REX.W.

Fixes: b5bbf10ee6b6 ("KVM: x86: Emulation of MOV-sreg to memory uses incorrect size")
Fixes: dd307d017b44 ("KVM: x86: emulate sldt and str")
Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 arch/x86/kvm/emulate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/emulate.c b/arch/x86/kvm/emulate.c
index e071b1de1dac..a31b2ab4c557 100644
--- a/arch/x86/kvm/emulate.c
+++ b/arch/x86/kvm/emulate.c
@@ -3353,7 +3353,7 @@ static int em_store_sreg(struct x86_emulate_ctxt *ctxt, int segment)
 		return emulate_gp(ctxt, 0);
 
 	ctxt->dst.val = get_segment_selector(ctxt, segment);
-	if (ctxt->dst.bytes == 4 && ctxt->dst.type == OP_MEM)
+	if (ctxt->dst.type == OP_MEM)
 		ctxt->dst.bytes = 2;
 	return X86EMUL_CONTINUE;
 }

-- 
2.55.0


