Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276099;
	b=hEJ756HzCYyfkRKboC1fdCigsrOVaeaxHADEwHMNEdjfHiwAVnPKalL3nfdhJ4VSXf8l
	 CZzJn7lk93VTqJ4t2q5gM+uN05KOUp7Qehu1RKB3rYacC8oOQNL0cuUWvXZPVmcciDD5C
	 ohzlnsD3osmWB/BcnqxYL7w5oAownScIeTUQjIjklnMwbEwUiHYEnjsfqPna0fF+ycGnF
	 Cxwjth2nf6c53MGom6sSyiGkj/9Wu80i8Zr6mlamwxNdbrtvdsMIxPd2VTNBa+bBdqsTT
	 2s//zBhNlH8W+nj3BvRpQBUi3MuCeSxQXb++qwU6bSR7VYShKlPvyKX/tazxEJzWx1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
	b=XAx6l9c1V21vcFxOjatAmd7AS9zAHUW6WxqWBE6CjlQ8cf0B8+rcgXhntoBfiKWZKO2Q
	 Yp0/56ZhgRrLDQyolW9RLwl5Ydw7sArHHgjS5pPvt1pnp1hbrylNEsqdUFKl2smc7OmDK
	 kgCSJuqgLhC1OqB5RVTpdh5LBFRaQv0JG5Nl0cMuACZianhX1QydF+YY/qKiKk6Ru8IXM
	 SeSq3/og8NyupGFJcbP6GriXyyKbjOQVT2xlR1xWcAOj3TQ+9/ZnarQdkF8m0+faHD9/z
	 aHjMXYJsxTW2ZYq3+fZW8UzCTdfs8L9W0+HMgIqfvIuqtMyDDzW6g6n8whpjuaQE28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDbfD4oA;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11A5606A335
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 05:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lDbfD4oA
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso2230690eec.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 21:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796276098; x=1796880898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
        b=lDbfD4oAeZEvOUp3y0AFi8FX+htVN3vIO9MAARLFdB2ZQ3LiKajy8OrFcM9P858YSo
         Ui42yXxYzulBRjl2tB+KYfNE3Xw8j8gjJkXF8pCxoVslIm03tWleTw6gzXd/gVGpX7n/
         Cm5R2m2S4k8WEeGVOkj6MsZUvV5a9+CHXBNiwvK3CpwczsIzBeiCJOrdcsuO33Xj1sQ0
         Db417GtcV7uNh0KajXGwnbA21SfnaMtK4MuXxVx2bgPl5vQEqbfzcQQcZzjLqonilKjd
         yUVov3bPzX1Hn96FxNKvvBuLU5k9e1kzpuGtWu37GP20t2k1C7UwfeTuTe97C+CRmdqe
         Agyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276098; x=1796880898;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wz6mk7CfL1JUknw+i+RDzfuAKlsPPbbwGG34cSZv6Rs=;
        b=FmOSP59Yu01i067Ef40+FN1a4f8Xnp9ChSawc8R9SFVtGUL/2xXRb2szs/1lmOUIkn
         zPDbniEH4jDC6ntEXe6EBqq6v6PYnHBiUOltM4ZwjFQyIn5hZoJWUTicKwjJDuuWuoOm
         jDEIFat5O9r1JofzvaVngHXiyta23DfrbphNMAnpLZr/gdR+WSPkvXaEhfvfw1xQRsSK
         +jqnrE/LfdHYIP9bU6F6rLnv43uvbhggfqwCOH07x5MICUPg3ZrER31j0P4uUyjf0MwG
         TE72xCbmMoLiQIYF1EaR8+5VUV+vFrX8ZvmWKmdjcJutdWKhdZf2Ubjdc01pEr4ILb6w
         m4WA==
X-Forwarded-Encrypted: i=1; AL+hErEcj+dH8EY95emB+wtTUK+ApGR5FFWKWj6mGWqk579sv+74nu8kuyoWJBbRK5zAny80C1A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+B9CaCrT+4LoW9UO57dHsJ5fAwXHV48mEepKw2lYs0iJrmBj/J
	ING89iZrSQ+LQ9Y57zmF025AtnBTvigv4YkvK2YAzd+b7XDr7lbm67UM
X-Gm-Gg: AZFdTZfaW8I7yPIUKpMqA8GmxEry2G7Qz7Gn6kAezckmot8C/idincTANSptzTnwGxt
	1FklXQLoJ2Bc/V7AzSdrHMDIhoORmzwcGJSdR2NT2JqUbrWI0IX1JItwkWYFKX9gft8FYQObbg+
	QvvPoFlYQnsKwmyL6wfibdPhiaIOFv2En9q4MhUrjfo5G3ZdrVJld9+n5Y1aGOW9jeFTQo+xovC
	C/TaC58saoeuYM+qjsnnEEpbv9MdyxX+JSln0OW+Bcw7YQszE68twaGY5kzddvXesENoDL3qKqz
	Cw1ulbKZfBzysVALtPTL7lC16OwJIBXDeviWoCs9qcCRQJr4eBjLKvsXQHOCmwWJMiONIA3NdhO
	TzCF5QSXbXZA+gU2jbfuOQADm3JMSoVkzLZtpeBjlABRoSHqyvl33NC0f7etwi6MRx28WRB7pRC
	QiBbv0i4/SzPqCsqqlyUN5IXzdKqaPdrxx1x3ehvt/OlcHiFvGu4i/JmNR2jsAez4wWcs5Wok9u
	k+hddIfkDjvMiBNqUNhGpAiF09XBojE2XHKolcAunPgwKh7ZC4jyHvipx/ELWWkyQvK1EhE0/oi
	m7kyJ/2Fd6iv8T5Q5ZBpgq91RenxfuEe5Wfn4aCp9uVbMOBXwDXLUpYvVncs21A/AEGd3c7B9vH
	qwddIcS2KE9S/2oePsMFQ3aHz+P3R
X-Received: by 2002:a05:701b:2214:b0:1b5:cae0:473c with SMTP id a92af1059eb24-1b5cae047bfmr2080135c88.33.1796276097773;
        Wed, 02 Dec 2026 21:34:57 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm122877169c88.5.2026.12.02.21.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:34:57 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Thu,  3 Dec 2026 05:34:47 +0000
Message-ID: <20261203053449.25917-3-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203053449.25917-1-youzih27@gmail.com>
References: <20261203053449.25917-1-youzih27@gmail.com>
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
index 92397516885d..82618f74d4ad 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3288,6 +3288,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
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

