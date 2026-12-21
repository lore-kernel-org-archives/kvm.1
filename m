Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854259;
	b=Kp8462cK/z2X2K2F5Tdxw/mEcyRiODxOKJi+2/zgLZ1l6GKKBZaFDr6KYaZxcpMuwoIR
	 /IJEhhrFmRxIpc7k3QIVQjeNqaNP+7wtHNsCJHDbrixOtQ2GDvIDnK9n92TyQlOjvnAxv
	 l7seydEtCfyQv5fkVvAcfdaFDeMesZF30DQoeVe4jrATQhc/GzqtGiCoqhtZw9Abf7Ot2
	 GF6zZsr4ysQ33+TDXdj8/mmXchPkNnfjIbCQDrR5mYVxxk6ijXxMd4PVzEE6WMJcWNyGq
	 uXBAvwhm2883eghtpFc4reH5IXRMXBQrr1OdeOwm9Lrmx3hcmmYpv0Y6y7/fOX8F2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854259;
	h=DMARC-Filter:Received:From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=ehrnY8a/MjvGjdBJ+U3Q8iq3hbF6J79/5KwWSK4hXGY=;
	b=WhdifLJ1EjG9YglWmnoIt70KN1r4z3F/Pf/lHUIjWpYbj4GmDkWnZPy5/Cna1hW3cTip
	 qwYRwG31I7qun/DNj7ajnLRPCNqJ1wL9a1iAEmN5OpvHs72RxAH7FHtGl6EXi6nN8TJMi
	 fwC5NEar6b4gAyDS08MygHb0U1v0dq88jRpZmhrvwyVDvamgSd+L0JJMQrWoPVUkMApEm
	 yABOd55BvfrLnOFDOF8lycli9G6uSnl59Xr3245tfW4lhqqe+ZHxjjwo2RqY587sqkApe
	 dz58uc06FBAyaRnw+33h+B71sTDCMy1nvPNdZQ4r4s08QGiQoXAxqQ+OOrTwwJs3EgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8F1606A335
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 11:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8F1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S9;
	Mon, 21 Dec 2026 19:57:32 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: kvm@vger.kernel.org
Subject: [kvm-unit-tests PATCH] riscv/efi: align stack frame to 16 bytes in
 crt0-efi-riscv64.S
Date: Mon, 21 Dec 2026 19:57:32 +0800
Message-ID: <179785425248.688048.2688576704293998024@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowACHE18dFClrRvqSAA--.1435S9
X-Coremail-Antispam: 1UD129KBjvdXoWrur1kuF1rCFy3XryfCw17Jrb_yoWfGrgEg3
	WfW3W8Wr1UtayDArZYvr1kCr4rKasagw4UGF4DGa1UKay3WF40qw1vkF4Dta4jkrsrGw1a
	k3Z7XrW7CF12qjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbgkYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW8JVW5JwA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082
	IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv
	7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02
	Avz4vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r
	15MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxV
	W8Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUyvPSUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

In riscv/efi/crt0-efi-riscv64.S (lines 157 and 182), _start decrements sp
by 24 bytes (sp % 16 =3D=3D 8) before calling _relocate, violating the RISC-V
psABI 16-byte stack alignment requirement. Allocate 32 bytes instead and
leave saved slots at 0/8/16(sp) unchanged.

Full kvm-unit-tests EFI build was not run locally.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/riscv/efi/crt0-efi-riscv64.S b/riscv/efi/crt0-efi-riscv64.S
--- a/riscv/efi/crt0-efi-riscv64.S
+++ b/riscv/efi/crt0-efi-riscv64.S
@@ -154,7 +154,7 @@
 	.globl _start
 	.type _start,%function
 _start:
-	addi		sp, sp, -24
+	addi		sp, sp, -32
 	sd		a0, 0(sp)
 	sd		a1, 8(sp)
 	sd		ra, 16(sp)
@@ -179,7 +179,7 @@
 	ld		sp, 0(sp)
=20
 	ld		ra, 16(sp)
-0:	addi		sp, sp, 24
+0:	addi		sp, sp, 32
 	ret
=20
 // hand-craft a dummy .reloc section so EFI knows it's a relocatable executa=
ble:

