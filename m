Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160340;
	b=PfwqIcif2EZs+wG409Q4evbMfDFhep3P9Y/7ZMc6bMxxIdFlzLI/f3Td0g9ogbbVjCeL
	 zKo14gfnuUhNGKU0CgrzI32Qhf+AS/AzbwJba81D/bO40G0UuvFFVeHcuswt83sN7YS22
	 ytTmw3iwtAgCWp94y3HdwPvCob0LG/bOK928AGOFOVOY+bFEeriE9toGeAGretz3yxH1J
	 6LvtHugcECGCA0d/CuiNjn5xHN8vPi+gMtBLJOOWsG/L8LQFdFm25wDH63yff0XEhX0hp
	 ZvHA4C1++A0JmdaxFawLhDiABrkRz7cWMAgnmUCbTmQJDxVeRZYxzm9/ZUwPC2TajVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
	b=RchGJavTQg+0w9vel4PyJMQAQNrzAs8CAmL7bwZC93Resle8tQj9E5GnkkcmbVUS79Kg
	 3hjElf4Pg0LqhPbw/uyxFFVGxmy7JfgrP3LhhIKueaQpg3fyP2Ym9IyEB0r2piIRWCHxV
	 NyAE89/NNhQ58GSZ5ek+QZvGbMYlaswfxSxGBHzUqbyrmN+76nqJ7IrWaKkO1CcPdWnrf
	 Zh0RX9FGsYw417QA1lpMh0xdJL7WddwlDZcpsnm733o5Dx1kVJLUlQ9/C8o3OcojHywy0
	 n+00D+ZNeSCy1u/rtyGjhJkoAyXFf6y5ZlKJp15au9OopMV1Abhlt1c7SnBTSdQfvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDD8606A68D
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 00:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDD8606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m7dAnXmM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso31384805e9.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 16:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160338; x=1798765138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=m7dAnXmMb7OVuJJ+6wQL/rXWz71m1mH/LRK0Qa2WfYJrNhUzhXXpCexBHDjiHOhlV9
         g+I19du+GcBE1o8M67S0uTJvy/4J2YnXdrF2pMeRh5wJiGLbECoGOTcU+rzrg1pmMprB
         T6e//lXPgjQS10/GiESnlLr+hiEeuHpGF+pmL3APEyJLRb4FQglDPKF3rmVV2++iFXg/
         YzcLcMaqSJk2DsurhJJQZMkRFOtzUPwMSDOG/F4S3XUHe514QkemMhs+0tj6/XXoAx3k
         lQNrf557d7pbWwDw5Wmpr+ZKphaZZAUmZP/gLAE+Ad7hezQd5SWoTC2i3F2drG6NKZWp
         ydXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160338; x=1798765138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XJGvGOh1BM3IVflvvNJ8uokldNsvO66clg5ui8wj35M=;
        b=kc88adeVxzawaB2RVeb3naLRTsB0Sz4cLSH73S/2wP750w262Mo387Zxqviqi4uQWu
         UH8dB1REltal6C7drgpiqbdSxZgoMmaoKtIbc0r5b0nmEqRGZdJdfInB+EPzuMMYvjcQ
         1UeGP0yB+RSobj32Q5ORBwZOK4/UOP3HsQreHQSw6FIidtX3HOHkyrW5T7mTVoLqovmZ
         3x/U3mL7klk5UDQPVoj0gSB4QsWDZxOMxtQpTVGOQA3z03LJKusIhFWWOQOBL/9UkZ8k
         s9HZdBApJDaqKH7KUDIYOsXRpsgsR8OQhSqt9TCGUuuCRggeP9bsGwu1OeQU1GGNaJqf
         IMsg==
X-Forwarded-Encrypted: i=1; AL+hErHhef/tTtF0Yf/0t3/7tbAWNFUFJRry9ZZBscjbXZuWbXfK1Ti5OM4zNixmw36f0YnSQPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGupydyEHQQwt9WZQXDhOJgFDfy+zZdfQtYfihRZfoGxEdMf7yC
	j8YT0jVKcGCf23UzSxBaybnjce1bZ8UEEwSPY1iTD+3ZpwD/eK108vlJ
X-Gm-Gg: AZFdTZdQ2BQ0/I09wioJ7iQsWl+TPR0h13aCwVMlg+oQtYSalrZRtnGS1KVrjmcvZRF
	yhiZGyFWyC90fUVokKnae0zKUp1xbqiUMZoe2p5jawXmiwgzSUDecwaVteJKHcz63ZRQiWfcEwn
	+Fodrx8hcCNQiOl2iSB+CyYdkkOabuXeuTWFXHRK8xUxo6cET2hsU3xjiaSSt+GYUoi/8AueTOE
	3rEKyl6414YkI7kqZ4jWTUmBJSk7lU/V7/Px4/bqYHzHw8h3SmD3eUj7JJPgbTkUB7uJRntSlOD
	DfPUFbjtjD8iYDAutD2fJxBLSyd0ywS81uspUKjaRzhs7jY1es8pVZ2BOf9fWFSpLPwliQa2hZS
	sPRvWd/lhyEucpcVmJr15cOzv+OyUbILiTazNmneyGdhpc76whJPwCaT1vRMmN+2Tnzo5280RQW
	RNER58wQAwBTUckRbUd4iLKws80H86JIBd1Ian0N1Aq8s3PYAurWRbBBHQwmMXCYtUaU70+I/1E
	ph9R1hxIzxs0OgOPE4owR84zXivXDuwZyyZQQXJC3ecOyTlwFUSQ2wOHkcDUJXZ4KPTFI9SG6zI
	e2CX5KcDY+yQAirpjyLW1ulIX/bTH+ObkLFlhLwVddCG18aazNju1vTVAA8SBIshS5FdGUuUd+v
	m98ofg+wY32OgCX3tf/PzDONmiCHWHvXBR1vZKx6b/ZdF3xLAB4gQg8yA1mc6YmpQFleU/vbYqp
	Z9OgnuZVsh9+xOQj555g3HdDAC7XmJUZLopqT3BFQ7LP/jZ/E9OYZsN9aGWk/IpFRz/Q6gMxzFI
	To=
X-Received: by 2002:a05:600c:1f95:b0:4bd:c97c:c886 with SMTP id 5b1f17b1804b1-4bdcf8dba74mr184944005e9.27.1798160338228;
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-28cc-b446-46e9-8104.ipv6.o2.cz. [2a00:1028:8388:a84e:28cc:b446:46e9:8104])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm511480135e9.3.2026.12.24.16.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 16:58:58 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Anatolij Gustschin <agust@denx.de>,
	David Howells <dhowells@redhat.com>,
	Scott Wood <oss@buserror.net>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/4] powerpc: Use cmpwi, cmplwi and cmpw instead of 3-argument forms
Date: Fri, 25 Dec 2026 01:58:52 +0100
Message-ID: <20261225005854.61216-3-pepe.schlehofer@gmail.com>
In-Reply-To: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
References: <20261225005854.61216-1-pepe.schlehofer@gmail.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The LLVM assembler does not accept cmpi, cmpli and cmp with three
arguments:

  arch/powerpc/kernel/head_85xx.S:909:9: error: invalid operand for instruction
   cmpi 0,%r5,0
          ^

Use cmpwi, cmplwi and cmpw in the six places that are left, like commit
fef071be57dc ("powerpc/dcr: Use cmplwi instead of 3-argument cmpli") did.
With GNU as, the object files do not change.

Cc: stable@vger.kernel.org # 6.1.x
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/kernel/head_85xx.S              | 2 +-
 arch/powerpc/kernel/head_8xx.S               | 2 +-
 arch/powerpc/kvm/booke_interrupts.S          | 4 ++--
 arch/powerpc/platforms/52xx/lite5200_sleep.S | 2 +-
 arch/powerpc/platforms/52xx/mpc52xx_sleep.S  | 2 +-
 5 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/kernel/head_85xx.S b/arch/powerpc/kernel/head_85xx.S
index 8e17c8642..029f1d868 100644
--- a/arch/powerpc/kernel/head_85xx.S
+++ b/arch/powerpc/kernel/head_85xx.S
@@ -906,7 +906,7 @@ _GLOBAL(__setup_ehv_ivors)
 _GLOBAL(__giveup_spe)
 	addi	r3,r3,THREAD		/* want THREAD of task */
 	lwz	r5,PT_REGS(r3)
-	cmpi	0,r5,0
+	cmpwi	r5,0
 	SAVE_32EVRS(0, r4, r3, THREAD_EVR0)
 	evxor	evr6, evr6, evr6	/* clear out evr6 */
 	evmwumiaa evr6, evr6, evr6	/* evr6 <- ACC = 0 * 0 + ACC */
diff --git a/arch/powerpc/kernel/head_8xx.S b/arch/powerpc/kernel/head_8xx.S
index 393e19ee1..93b065be2 100644
--- a/arch/powerpc/kernel/head_8xx.S
+++ b/arch/powerpc/kernel/head_8xx.S
@@ -397,7 +397,7 @@ FixupDAR:/* Entry point for dcbx workaround. */
 	mfspr	r10, SPRN_SRR0
 	mtspr	SPRN_MD_EPN, r10
 	rlwinm	r11, r10, 16, 0xfff8
-	cmpli	cr1, r11, TASK_SIZE@h
+	cmplwi	cr1, r11, TASK_SIZE@h
 	mfspr	r11, SPRN_M_TWB	/* Get level 1 table */
 	blt+	cr1, 3f
 
diff --git a/arch/powerpc/kvm/booke_interrupts.S b/arch/powerpc/kvm/booke_interrupts.S
index 205545d82..ec468ff05 100644
--- a/arch/powerpc/kvm/booke_interrupts.S
+++ b/arch/powerpc/kvm/booke_interrupts.S
@@ -515,7 +515,7 @@ KVM_HANDLER_END /*Always keep this in end*/
 
 #ifdef CONFIG_SPE
 _GLOBAL(kvmppc_save_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	SAVE_32EVRS(0, r4, r3, VCPU_EVR)
 	evxor   evr6, evr6, evr6
@@ -525,7 +525,7 @@ _GLOBAL(kvmppc_save_guest_spe)
 	blr
 
 _GLOBAL(kvmppc_load_guest_spe)
-	cmpi	0,r3,0
+	cmpwi	r3,0
 	beqlr-
 	li      r4,VCPU_ACC
 	evlddx  evr6,r4,r3
diff --git a/arch/powerpc/platforms/52xx/lite5200_sleep.S b/arch/powerpc/platforms/52xx/lite5200_sleep.S
index 0ec2522ee..d6d3e871e 100644
--- a/arch/powerpc/platforms/52xx/lite5200_sleep.S
+++ b/arch/powerpc/platforms/52xx/lite5200_sleep.S
@@ -187,7 +187,7 @@ SYM_FUNC_START_LOCAL(udelay)
 	add	r12, r13, r12 /* end */
     1:
 	mftb	r13	/* current */
-	cmp	cr0, r13, r12
+	cmpw	cr0, r13, r12
 	blt	1b
 	blr
 SYM_FUNC_END(udelay)
diff --git a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
index a66eb311b..c87f0ec51 100644
--- a/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
+++ b/arch/powerpc/platforms/52xx/mpc52xx_sleep.S
@@ -31,7 +31,7 @@ mpc52xx_deep_sleep: /* args r3-r6: SRAM, SDRAM regs, CDM regs, INTR regs */
 
 	/* wait for it to happen */
 1:
-	cmpi	cr0, r10, 1
+	cmpwi	cr0, r10, 1
 	bne	cr0, 1b
 
 	/* lock icache */
-- 
2.54.0 (Apple Git-157)

