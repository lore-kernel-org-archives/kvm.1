Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625332;
	b=zLehqQbRK2v4ea3cW5Lp6z41NRGa8E28IjUmfmXlpJheUmrN3MqVZJnpH4UYgmGXT+Qr
	 dliVY3bYh/seA2qXeMT1py8Rel97+yAPPQoCnd+ESBuqShvC2dxikYn225Sql2QINSoqY
	 d+iP1X9XLTy3sGD3Nkul8NxUISg5dCDJxncwEsIZ+tvrmmZXqPfLDdfO4eNl3nMZix5O6
	 OhkxZpuaVWpb24/eETs5lvW9DFt5AnLez6Nhhu/Wexa4Dw+zGmldlDQ38wnxQFUBGnzi4
	 UEqlWftSg4DTqH/WuvOmzZKxt2RE1ubMNOOGNSGA5gpgieQgGa5hNSRFCHj6FM8W63A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
	b=nQ9io7kX2jDS2nClNC15+ab5zesIgYFzM7akNMT7YBHmd7HaVpHsbi++b1Pkcw+k4qnl
	 bcYaSNBjUuSMixmG/bKqU/+nztoLmM8oU6AXFWGC6OD/L8slQFKwqJ/1gEs39I/LSr/eX
	 Hdl2DI0xn58uRB09faVN+jJokgiGhgbPbLP0m1CZGqt2WzLjbX/ezY80HxLk0WV6xkXsd
	 6qb5WiMiiwBU14PH4nD1F0RHPoL6zMBNnhIfFv6PF3kr3P8BONYkV9Edl1ZvbmdFEE+yc
	 Kt1BnnReGJCbYRLuQ1U9BQRQZi1nuWUKeJcDytcMQmjfNhh08elkyqhVBx52VLbm3Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzO9vF2p;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6345C606A683
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:35:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6345C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IzO9vF2p
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-38741546de9so1298727eec.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:35:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796625331; x=1797230131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
        b=IzO9vF2pJ466Z3Jc4FZxaRfI/MvAWiR6xE6WvpaGe7X/7I4JS6/fDJ6LQKEC11ve3p
         iRpfeQ0LtY7XsC3HNfOKtP34NuQDDrrk3cg9MuqHRbOouUlDwgMtVOZw85fq5u7+dUEH
         j16M8LDAsNWsr+7W4GWbnkWcfFuXaDIhlUCHravQCnn2skBKhHzyBQwh2SFbvnwGRCaj
         eDl+wdxe5cJaIpY62wQx7t1BI13EKBcgMHIXr7UetOackVE7LUlCGzWIGWeFxj3/9dgc
         BdjlKhuCkr/iaqTa/hWL8remwTT+kE1S09JcVnHuCa861rSo6VkXGRV+Bn6D9XqSi6P2
         KTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796625331; x=1797230131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JI908djOuhbBkfW0dJC4IWEZqsVQPF0hUpv3WH8Fljw=;
        b=07iwvwbuSkLa3NZ4+bjGRzkmeTMxJII2sHGaOGb00O2D7HThtVC5dxQR3lAotQnS9b
         z7n38YpUDYQU6oIfm7LjL7TI8UQTorB6Gq83L9bq0LQ9V1dN4yRkyxOmK0hPR2Mw2D78
         20855E1XPynzSyDPgqSNFEZigwrkQgEiEFrEtDUqFEA3Vrd/l7rKAufUsueZTOAoWihx
         Ss2XbexalrIoiKtlJ5AUTZ9ZEA4nlO8smAlRFNJueTKWIR9YomaNWwL/y0oWXZK8sUlL
         N9aZGZVvnjIiP/ZOT5RjpcQ1/7K3XBOIPC+126yoHGW34VppPbsp64TQb7EI7RPSLCg6
         eVaQ==
X-Forwarded-Encrypted: i=1; AL+hErEcOKq2AQF8p1f/6/EgEysGCrDMjH2yxrRooMtyE0EzGiCKzrSimJsmzyI1XZvnwgYBREE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0tHB7pycRy3/FDL9h35h3chmttOAzsXnwS4hck8k2DWmIhTHC
	hNvgPb3B3HYkibnK/9Sed7Z1KQcKCOPRnipDHE8waw5guNyTeTEQKSpe
X-Gm-Gg: AZFdTZeAaj0yO++C7YP+syAVZ97CpT58X+Muwwu5FE+SeH2VCgipueNqJjT76oKmstu
	ze+66ey11eGvVyKsH7oWa33WqS/n8lCOkzVfxPPWBvTWlWd/IxZiprOHyKIuT0tjqaUwjyI8lS7
	FRuEpqNWxRoxA/cyZXhDM5kOvWTL2WF9yolaW+MTAqTR31OJHdYaMipilb0cIgmwyiu5PVD6clB
	I4xUV6gV4kxgRijeGQnKNLu3kXPBndeafEDHSBnWSgQDe9LpCjEoYyHTXVOVZHgVRWa197t0JQT
	c+ZP5URzsXafLci0ysFzkbZKgSctorp5dWIOBm1iZk4ysFnGvUjXzTKjD6SCCc2D973+b606fMQ
	In8Iy2NP2hk3d+tFDqZEWf6mUi3Q1GEiX10OORRnrL2/kzqjqdIR7kEzMks28DODwBjcfSp71SJ
	QiLuhdYlyzRtLrYkOVw3ChxcbtZwihABMdLACz8e9GyA8HxKmiqk5EsCGKkJq2TqapXaMACt+yP
	DedmktFPqzqSK5ZlmLehEsaMpsnwyUyjyyWQB+R2hiygekO+TzD5oDrEPni9yk3ef5i1NOPEEin
	JE6CUKoZ/dVU5wZ/5UAmjEXNgTQqH7q6QXxNAXpr8h5hntuduWef0xQF1Ey69r50FWDhP023N/s
	TTEHsbajy8I2M1R6vZVZ+Tf2xoALU
X-Received: by 2002:a05:7301:5157:b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387521cac3bmr8571206eec.41.1796625331355;
        Sun, 06 Dec 2026 22:35:31 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm42889309eec.19.2026.12.06.22.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:35:31 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/3] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Mon,  7 Dec 2026 06:35:21 +0000
Message-ID: <20261207063522.3605425-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-1-youzih27@gmail.com>
References: <20261207063522.3605425-1-youzih27@gmail.com>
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

SDM Vol. 3C 29.3.1.5: "The activity-state field must not indicate the
HLT state if the DPL (bits 6:5) in the access-rights field for SS is not
0."

nested_check_guest_non_reg_state() only checks the range of the
activity state. The hardware cannot catch this either, because KVM
emulates the HLT state of L2 and never loads vmcs12's activity state
into vmcs02, so L1 gets a successful VM-Enter where the architecture
requires a VM-Entry failure due to invalid guest state.

Fixes: 6dfacadd5858 ("KVM: nVMX: Add support for activity state HLT")
Signed-off-by: Zihui Guo <youzih27@gmail.com>
---
 arch/x86/kvm/vmx/nested.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/kvm/vmx/nested.c b/arch/x86/kvm/vmx/nested.c
index fc459ae82349..fe7dce3879b8 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3289,6 +3289,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
 	       vmcs12->guest_activity_state != GUEST_ACTIVITY_WAIT_SIPI))
 		return -EINVAL;
 
+	if (CC(vmcs12->guest_activity_state == GUEST_ACTIVITY_HLT &&
+	       VMX_AR_DPL(vmcs12->guest_ss_ar_bytes) != 0))
+		return -EINVAL;
+
 	return 0;
 }
 
-- 
2.43.0

