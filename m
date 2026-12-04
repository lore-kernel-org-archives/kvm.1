Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374111;
	b=ydgNRqtx/zIyXccZ7AjU+m4OwIqlPU+u0QCL1X9VUJecJrE1DIR9leom7bcNUWDnbRWK
	 x6pTGn7YLGnS6lybQ1r40qUMFBy6uqkOYbRGn7lhZjSCRFHiqE5oy49Agdgf9UZ8CNPOM
	 T8qWMrxD9BBFshaE8jhDehKfjU267qr+3R6BFytPEEC8aLfOWkHMObzwbN00JG97BoFke
	 KPuaet2K/xmIMBjGZhbXYRmbFG36uLOISBnEvqQLSzi3PMuDZC/8oDGVCm+RT0n/3cFqk
	 TzM69yP9lJwsalGCnmSAhNkHrDjNWWi7ZdcoyQyb3bHSsm+za2Wa7LIqGRW6bj7wsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
	b=CqHvemA4BGYlfHDnxW30bpU6YTvQYXXsuRxbPgrEwGc6ye9wKqyb97eEbpJsg6mRwZ1G
	 OAv+7dEQa5SHZjfe+33ZMsfnrKejalUYB8qh8hiGg9Y3TE3nG50HFc7UzF/0A3m5oA5N6
	 qHLYTCqY/eZ0zvOhKLngTIXj5TiOD5pOUSIKbKV3pvt/8uG1ONv/1I3+ynVJ3LBbe5DSd
	 o16sjdmsc7uRZpQu5I36Ln9muJapEaKwtsrVg6+U61pIFqDg0aIUFpN+f6vfDVrugrX2e
	 ZiSO7UxhrHy/KnJzQlZd8/i3EOL0US7qg2UaygHl4h1d3Kse4DnJBhvWiHIUCAjF1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D4E606A6A4
	for <kvm@vger.kernel.org>; Fri,  4 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D4E606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=P4b5PzS1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so5957185e9.1
        for <kvm@vger.kernel.org>; Fri, 04 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374109; x=1796978909; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=P4b5PzS1tB/wXC8wEqqdhXuJ46s5m1gGtfFsGJgF2eHcZamvzp/BXUUQPxmMNKWO2M
         tBLGxL1buRWZ/uHx72iIogWIP9aDfHjn84WZMvkcZO1ChHYmMWAo3+NkEyuu4Kv4fAhv
         NZzKrK8s3w8HQdHcqW7rMccUvSNsK/GtQF4Dm8JvlfB0Z6on+S89HGpA9ddZOh7LAfKg
         gUVUkMoOM9/9EmVJcmVsh13b6hd1/uh46T/OJY+Zs/yqhq4P/t8TftlfBXjsQYfSa3x6
         PfQBru+TaXB5FjJFEGglXlLs/Hvi8UjRyF2NOYecFNMNcaSIt8Gh+Ch7OHGuQPnlIycc
         R84g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374109; x=1796978909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFAbSv4cznoPaem/O+hsty4xOKijYEkCsxbjv+BSZ9k=;
        b=HS+GbVknT1lD4GEpBV6U0MAtVYlpWyvCZzLYjS0c+FSwYTfWXLZA+PflzGYGn4d3a0
         efQMTT+v4RzlYiWNL7v7FsamRrlH0+TsLO2DsUTHtkkKjQmHOnHn0y5fU06Az+BcoACp
         zqO7N9vWJow0fT1tIvg86v5FsSBUH6JpSCtBt8AglfPwskTJR9mPYseiL4Dm6rkKY/n2
         bn2olyTb7Y648Iql5i8+Q794gdiY232vqd3ppO5jIvy4Xkn6v1JBQOWpEIE2/f33HB41
         7HlWTKQwTjPoQ00HMI6dfQNIqwS2V3iDYSFGRDNPF0mJBUnLHPA4noLAQ9+H61BpVXp5
         1DiA==
X-Forwarded-Encrypted: i=1; AL+hErE3RETyv029oVdTUJ5vhikYehKSNr9kEsoU4TSAMGWrZZK46rXnZq1V1X7AHqmvcYQZWkY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bdax+SMdbObjGgeyuPTET+K3pdsUE6kbPC2lHC3VYXgWmHb8l
	PENSaTFk2/xnpRVeDQBiJgwymWTiHUNxYe7S1VhzsnR2IVjDqFV85Q0gWQyPfLjjVZs=
X-Gm-Gg: AZFdTZeyOmjVZ4zTgwhiUAKuvXdL2IiNfE23sFr3CFCoyv+HCWwfEpZdeSxOiHJLqqF
	UtLPiHPyyeVgMIwKvla3q8kTpJzBHzoFdJMxOI2V3Wtw1fANFNIfrxneXKB2UNWwtwT6UR0bL7N
	7e1TxWIr2RdhN8TsVDQqiwZu7sjyWtOa6J8xguVw7KuvjNsxZzPI1pbKko/BP8FmTFR2uWRVZ4+
	By3I1kIrhrR6ZuRTht7ChUu8u+8CHYpBsZb73SMHicjpRpdelF1/QUrZNaUr/mrfwHM427Hzcei
	ZIwAl/N5WCN6lJ3oprH3SVuNA7luCv5A4I3GsBcYqRE1sw2w/aORRXq9nZOt97MD2IyD2qkJHUF
	ynMVwyVI94uCCXgaz5Kd9XLlA79VQVDccVH2Qy6alhD132ErrR/fiohoFKYNDKD5JOWf06Z2sKk
	dTryVCpk203Mdh4Clm8eGlJFE+1l9+kvmmAcDRThar9fNY7LIgBzpMxE0qgnOYeeCY6d8mF8PgF
	XGrC5eBQqLEPY77NATchuKP7yneBFUFTRt3mfm8N6Mis02Bt0BG3aN4OmqBp3FPXRMJRFOs8cua
	WNMAqXVhc2a8jcjY4z8+u57OzpBXvI2p1SHKAPXS
X-Received: by 2002:a05:600c:6291:b0:4bb:abcd:4233 with SMTP id 5b1f17b1804b1-4bbeb8bb713mr22940815e9.19.1796374109328;
        Fri, 04 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm143303625e9.8.2026.12.04.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:28 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:09 +0300
Subject: [PATCH v4 5/9] KVM: arm64: nv: Discard nested SError in
 kvm_reset_vcpu()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-5-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Vanilla KVM stores a pending SError in ->hcr_el2 but nested KVM stores
it in the NESTED_SERROR_PENDING flag.  Clear the flag for nested
SErrors when we reset the vcpu.

Fixes: 77ee70a07357 ("KVM: arm64: nv: Honor SError exception routing / masking")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: New patch.  I split it up like this to make backporting easier.
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 4b1917b48edc..1899d927164c 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -206,6 +206,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Discard a pending SError */
 	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+	vcpu_clear_flag(vcpu, NESTED_SERROR_PENDING);
 
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.

-- 
2.53.0

