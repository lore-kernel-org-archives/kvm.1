Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798303214;
	b=wl5f0bJnBRK8ospUPsz+UzM10oueGHBmXqcT0eYC1ojlFiWp6oDQw3fZ8XsQ6kQ9h09w
	 q5upnqV4jjyUkK6oQ/829Ychm2esceT/bLq7ar+i14trf9NghRxHabMJrj6Q6m+BKWEYK
	 DNjSjPOGw0Z9BPlYa2NymZv1hX3MHVMip9/TKb6td1RJKXgM0iOocAguIdJyIKf5eSk9r
	 D8hnXm6r75Cqqf82wLPhZXVcPVVs05gFZENi5SPGZgmHm/u7OUcSRqVwOIMku68G0KMEG
	 lRRXvv80vGFfCd0r0jiVvumooOJukkjNA6GJDxqN2LkRpCr45Y4+FvFqt2pNzl3wJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798303214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
	b=f9HFn9tN6C0rdGssuRb0rFe1kc+g7NKhlXcd3Vk3IgAxkKEliqOxBCKCqXmL34HT/h7o
	 k8CGBVruZslx8ukvnW//lsgSOwd7V84Ek/i/8CHsK44SNrI2i5m4b+927jn2rRTJVBF8T
	 GXu8M5Rv73tqXnCOd7bXSBO7EtnzMxh9rXXQRNMKHfjiQr+sPeCR6Mbzvx5wcFp4bwnz7
	 AgJilQUlRxuTL8YAhqrNtmmDq6HblG5gRFuv28IdeBgKQzA/LWUoaq83Fv9j9N+zkH1Mk
	 ycCpJG3GX+49qA05PhAoG6kItCkEFFbk9AME5rBXxwPP3q5a5tj1F59DDEQ9QvgTHhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB3oKBy+;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A7EF606A32E
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 16:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A7EF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QB3oKBy+
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f72401e697so17076795ad.1
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 08:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798303213; x=1798908013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=QB3oKBy+CW3/YmL2DPajMn2JQ+aQYR+j5X8/nFio9mP+358kZapYGoxEEngu9i835h
         eanSWNThdhdxNrs5OKeVPMee4k9l2Uw1iicAWMc1kZueLYXql7acYIenay4wyWSEZAmN
         L/dukq5HdN5cex29Drlw4gUeStKcZUTvrLFZ+15QvNpEDiCKvJpc9OcFv8NTxM9/IrT1
         5dgZPUv9TBFjgHbQtX7a+aoaBFm2vr4V9OTe/sXUJnbSr3tOl83SHFmOHJbMFjDOT/U2
         A19Y/bE1k3vtaeNVPIF8PZjZ/IaMz59XIA/T3UALJt8LT51fRaMarwK+FIPEoG4zuO5z
         4a4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798303213; x=1798908013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DGlTCylGg2ZF5zJzMRVDyqzOg8K1h0fh6KPj9rCMCW8=;
        b=JyMpNS1bTZy5jQuepPLG0p0XgAbQRzFE3a8c1hYNiPaPcfD/yAUGaWmOZEarFGMWo/
         +7+BU/+4tyyq9l8g4CiY9EeskLnHngbe16TK5exjjUK4XkMCoEF96jBQ1beZt996MiJh
         mRcND4xgWOoM8p48alhQoJpOHwewSYd7/Gshv+RMwWnek9BMQbgkCNDdqtdDBzlTCSvA
         D8gsa2HqEer5nIyHu8F1EtKUnGZOBIYtkqBvjr4z3xNaAffc0cY85Hni/WFj7tk6QaoJ
         tFSoQbQuM3zegGL3RgAv+ZwfiTA0bhyVK9OQmKor3lBx6akG0p+tK7Cb5dyZDd02Vfi3
         3Eeg==
X-Forwarded-Encrypted: i=1; AL+hErHcXNF9h8b4u9971gvZlMrKMoMMen/+5+u+MFhGGJOBBUjaoU9QdMSqcLa1dh6NYIInPh4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtp44wkPYdaepYWgsZ96jSJXlBrUef8tHc7A0q3jyHeabzi/tC
	/5UJsCoJM95N5CxLwVZ2igcwg1DQ4Y4JGMvq89MD39UWb4w8UyEE3gIa
X-Gm-Gg: AZFdTZdFrwx98OqZnQ3yP6zQ4eka01A3jfQnSNU1/ByE0BW7BUSJ47z/X5JdCukZ+il
	brS51AV595hImdQ+VrC08NdEs2ZnIna+SLgtGQDWYXqK/H/kBPi00BFkeUM8c3jK5nCtOR/LQyP
	sPlQ//6s8uywHsZrfgpZcSlg7nHJMrmiXV0iifWqW/l4AtiVHD6UbU4w6YzJOZhbZ1+AnHcwLCC
	XcY3jgtJkbeYGnzsijFcWH+4VH5ckRBepKanqEZ7V+rrSlO21XtWHVfN8oaVdQ2FJE/qWv16u85
	8P3Ydk6bEuAzCjDoRzAlumkgDMksOMuoPGg6GRqydXz56ArwW+hu9BjFUjWirwGbwX9AJnfsply
	LSmpd+y7+I2RXa1OoE7HhVT+yuHF9M+qhlWgdew1YjLu/PFBciFG7kjiM/EuCkZPTVXrKeTERqA
	nq9288DXQtwAB09zsLX7yYJd01tfLFeXeBBct+aA9jxdpoJjJK5zRaDOzoGdxh70wDtv9/a+mFf
	+o6VQeu2j6ejN6Nq23FBU8OsuRLNnBVKmDIyk8FoAOGDkok8WgjD4+9VZ1dtpNciBqOg6szqLTR
	Ty1n7xpk1T8uo8St98mJmE62+IJpZ2zi0H9OoEmmJbPQnHpkRzDrYWWoJxyM6ZjesJYuWqkbUnR
	+eMguS5qQE5VnVD36lyTqpUTSOGYx
X-Received: by 2002:a17:902:e948:b0:2f5:4c9b:706b with SMTP id d9443c01a7336-2f77236f990mr115519755ad.40.1798303212607;
        Sat, 26 Dec 2026 08:40:12 -0800 (PST)
Received: from zihui.lxd ([137.132.212.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm16719448b3a.53.2026.12.26.08.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:40:12 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/5] KVM: nVMX: Reject nested VM-Enter to HLT with a non-zero SS.DPL
Date: Sat, 26 Dec 2026 16:39:58 +0000
Message-ID: <20261226164000.766825-5-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226164000.766825-1-youzih27@gmail.com>
References: <20261226164000.766825-1-youzih27@gmail.com>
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
index b74a8d7e2d2f..be2fe8fd89df 100644
--- a/arch/x86/kvm/vmx/nested.c
+++ b/arch/x86/kvm/vmx/nested.c
@@ -3259,6 +3259,10 @@ static int nested_check_guest_non_reg_state(struct vmcs12 *vmcs12)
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

