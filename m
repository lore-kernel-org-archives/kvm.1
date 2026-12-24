Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109159;
	b=nl8tdGrfsMVJZhPb9NXmGvmXO/MFbUUNPFTp7T7LfEVfXpcw8ETkVMwbHLCj//hNByuf
	 VotS3fvBA1q6bXF4TmwSF6Hyut3dv40EPBUIEmZBSvn2ljVx1AEbiW9HBwysHxO7Fr8Fv
	 V77Aj9P+JcbyjDaZ5OPZD7+XOiDwzf4+Q1MJifGA0/wdc/viSxve8LqUF10mt7QYdk8x7
	 aOfD3TO94YyZ2VthI0xbrCcgK3hAs1+jqPyJ30Iit6OCxpaNuh39U8XjUH3kV+UNq1Gjs
	 j8vdaaKI1zE7LMRneNE4hceNK1k/NxVx0xU93p9Ei5RrsJKoyX5aLnparWA2i0xw7sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
	b=VRROYojWhSTdALWcWT9kWdFxEPXzjaibYKlKfPoC5qLgl2W5P1McYsvXvbl2mfdSQGcQ
	 VhJQVMT4OInfhvt2JiiXAQ4i6Xava1Itni/NGaJzCFjkjnPiz7MDJN0kpFnJGECbL0kkN
	 niJhExK8uLB3zlf0Y/E0dPdW2L2w5djw2PbFucoigsFHE5/rjjo+uE5VDRnOUyDFC0gaZ
	 zT5nXjUUzg4Hd18WBYn63LXcIAS1VeeQV2TuELxh0fNovL6K4wpW9vL9vb6Jo7YzFci8a
	 vVcORslzHLsbojc+5xguVGtOdckm+qhm2Su7DVsRUQX7wYyF0cKBOeiNBZsuqqXhrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rezCQ6vH;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA10606A320
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 10:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA10606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rezCQ6vH
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b7839816d1so1734759c88.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 02:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109157; x=1798713957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
        b=rezCQ6vH3oAWoEaR4+wRPqvhwo0vRLCz+MQqblq/t5ARmcoXm8PHgD9JT682vicc1m
         6bawQ9/HkqJs7v6MazlL+sQFMRIpQztvP12WTN3bcBwwsJOqP3rsJSt4YDPRP+COvabA
         BLHjjZCQOlYIAsjqREYdC4uKwZjTJdmJ0zFccDALTr6x5bYeHOgGxsYhBZNOR4GCZI8o
         7Se0VodON8XNgQCwJbBd6J91pKiHYbfhPyfVixl9A6MywO3l2M/7oqaYTOVCVVe4oLz8
         D588Be1ObiMj1j3od4WrY+CzhubWP7w5mnWpBMtfmjCJFiDgoYBJLTKhHMmjPQq5INo8
         RT/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109157; x=1798713957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aA0qrCy8RXLeBk7jymJmuKdnXavjrrKD6BRC7G/veV8=;
        b=UKK8HHbA/tBUBOZsu0pn6Fz8JUqCFS2kIZaP98m5oygMDfUyoe8tPWeRlB5F9ZtN33
         Oy7OoUmNh95t0pDki+9qoYIc7lmjZDLfiGQvSJ9C+GBWJI3NW3ypDtmwTpdQUnruXRDo
         xSTzSZE46SwPbA6mROgHOC75+Le7Li5Y9/Su38CD4lJEFYbrHQlnc5lXzpQt9PwSNZF0
         AJWjSXn0W4sjQVuC7NHLcFg4id+q9mMgfOf0quRCyX2rooTXsU3pCANAgPtkkZY93rH0
         hM+BTjxCBjzkRLdEdsMU266QS5xdJp1v/oMNH7Q633CSKjjIOyME/TsmjTrHjubDCC26
         FWNQ==
X-Forwarded-Encrypted: i=1; AL+hErHANpIdyp8zXewo/M5NOetWJXsj/xQ6LigB1bFjsrE7MZZ1pLY8lqnfDcs/xjYCNQRyrRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhhxcol6q8btGjqIu8CKvN+BYG7iFLxSybFA36IZOY6uRpVQgB
	UHx0o0ZMAy3IGxvJZvvz+yDcMn5zCmE5R2rn9K7wrVK5ofS8qWYVyW9F
X-Gm-Gg: AZFdTZeDDOqB24vZsq0PnglAqcXaL1nfuMc1uoJwqcA4F2MmNhmhXVF4BbQZ37GzWfM
	iNpq/qei/jdlmQasAmSDUivJwtX+DFjnLE9kUgbKnhiVSxdfRAllPnr+VdR1orawq5cNtuYUGhg
	KP69ETqF+R5m31WhF8+TgdFDuhz/6UpIT+1X1kjRxqc2MAnoD6XoIE44+lHm1HQlnmU1ydTnu5I
	/jBurtneBXsH4KZtOg1tv54pPDzqTl+P/olS/eOtaRp3w3Sus5wC0I4UiKTKXWoMdpCM4cjVbwy
	nAOrNR/Oq1YGMXteQc4g8VuxJIt9qjgTmRcF3kod5y3iKayVuueRypKar5ODpo6LQW7N6XoCXFH
	7ZWgArKWr4mslp+EjtfaaWSfDZaJOpWj7QQ0vi5dX+NvCK/TenLzjgAps4V0/7uKbWP68IX8TAl
	zGqlY7Jg+kP/M1Qt8CrSNXnXNxCW7TMg9dowoVH9Q2f5mTJFl2N9/aldkblSyYMhJYrX7inI/oV
	4mwwpFWIuTo2w+G8Z35bdKERrj72RPAzK/VefIsUnB5FwKEJdYGhIxrZ/48Ml0AP7XJ5RYlzfwB
	ck+2/1/CYP9secTvvFUA8fbhK02lqLVJAVT7dwRv5HXH1BJfxR+muzRcICHdp3eVdPDXCiqvUNk
	wEhBf3rizjckglqmFV2ZnsNKiV8cnrgnNVsjnaFA5
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr6956714eec.31.1798109157072;
        Thu, 24 Dec 2026 02:45:57 -0800 (PST)
Received: from Soun.skbroadband ([211.176.214.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm5366578eec.20.2026.12.24.02.45.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:45:56 -0800 (PST)
From: Kyungjae Lee <holyting07@gmail.com>
To: vkuznets@redhat.com,
	seanjc@google.com,
	pbonzini@redhat.com
Cc: tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	dwmw2@infradead.org,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
Date: Thu, 24 Dec 2026 19:45:41 +0900
Message-ID: <20261224104541.2811846-1-holyting07@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Access the SynIC message page through the default address space instead of
the vCPU's current address space when delivering a message.

KVM processes synthetic timers before entering the guest, regardless of
whether the vCPU is in SMM.  If a timer expires while the vCPU is in SMM,
the message goes through the SMM address space.  The message page belongs
to the OS and KVM doesn't check its address against SMRAM, so the message
can end up in SMRAM, which the OS can't access.

Everything else that KVM updates asynchronously on behalf of the OS, e.g.
steal time, kvmclock and async #PF, already uses the default address space.

An AI assistant was used to find the bug and to write the fix.

Fixes: 1f4b34f825e8 ("kvm/x86: Hyper-V SynIC timers")
Cc: stable@vger.kernel.org
Signed-off-by: Kyungjae Lee <holyting07@gmail.com>
---
Tested in VMs with kvm_intel, and with kvm_amd under QEMU TCG: a timer that
expires in SMM no longer changes SMRAM, and the OS gets its message.  KVM
selftests and the Hyper-V kvm-unit-tests show no new failures.

This touches the same lines as "KVM: x86: hyperv: Deliver higher-plane SynIC
messages through overlays" [1], which keeps the vCPU accessors for plane 0.

I'll send a reproducer to the maintainers privately.

[1] https://lore.kernel.org/kvm/20261113183448.84094-18-dwmw2@infradead.org

 arch/x86/kvm/hyperv.c | 32 ++++++++++++++++++--------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
index eaa44b68dcc5..b4e7d497db32 100644
--- a/arch/x86/kvm/hyperv.c
+++ b/arch/x86/kvm/hyperv.c
@@ -774,7 +774,7 @@ static int stimer_get_count(struct kvm_vcpu_hv_stimer *stimer, u64 *pcount)
 static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 			     struct hv_message *src_msg, bool no_retry)
 {
-	struct kvm_vcpu *vcpu = hv_synic_to_vcpu(synic);
+	struct kvm *kvm = hv_synic_to_vcpu(synic)->kvm;
 	int msg_off = offsetof(struct hv_message_page, sint_message[sint]);
 	gfn_t msg_page_gfn;
 	struct hv_message_header hv_hdr;
@@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 	 * .msg_pending before checking .message_type.  However, this function
 	 * is only called in vcpu context so the entire update is atomic from
 	 * guest POV and thus the exact order here doesn't matter.
+	 *
+	 * The message page belongs to the OS.  Don't use the vCPU's current
+	 * address space, the timer may expire while the vCPU is in SMM and
+	 * the message must not end up in SMRAM.
 	 */
-	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
-				     msg_off + offsetof(struct hv_message,
-							header.message_type),
-				     sizeof(hv_hdr.message_type));
+	r = kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type,
+				msg_off + offsetof(struct hv_message,
+						   header.message_type),
+				sizeof(hv_hdr.message_type));
 	if (r < 0)
 		return r;
 
@@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 		hv_hdr.message_flags.asu8 = 0;
 		hv_hdr.message_flags.msg_pending = 1;
 
-		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
-					      &hv_hdr.message_flags,
-					      msg_off +
-					      offsetof(struct hv_message,
-						       header.message_flags),
-					      sizeof(hv_hdr.message_flags));
+		r = kvm_write_guest_page(kvm, msg_page_gfn,
+					 &hv_hdr.message_flags,
+					 msg_off +
+					 offsetof(struct hv_message,
+						  header.message_flags),
+					 sizeof(hv_hdr.message_flags));
 		if (r < 0)
 			return r;
 		return -EAGAIN;
 	}
 
-	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
-				      sizeof(src_msg->header) +
-				      src_msg->header.payload_size);
+	r = kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
+				 sizeof(src_msg->header) +
+				 src_msg->header.payload_size);
 	if (r < 0)
 		return r;
 

base-commit: 692aec42b44998269c8c70b6160b127308bc9114
-- 
2.43.0

