Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592903;
	b=Hhs5qpZ+qpyJy0TVodcn7+xlQH59pfahfWDWGLbKFhgbt/EzOo2chBRt90NIS9N4moHf
	 uuIwS3U6wvYm4zmxjPhW3qVyfUj4twyxccaz80eF+pa+rsHs75jTnlMzOTVnUDXrKqewx
	 rtE7TbIV1HAq/VY30bWFl9wm+I6HBIpoePj1s4UGGj1HHCc+knD8M2eWUIN7s58MQiUbq
	 eeHYIKHexHoPcooFDdh+CjF95TmJDHaIWwInXfSao3i5pfI/qj96jWd4BIEyNAIfDm57e
	 14vMmxV4+6fC0cUbBuWgXYgXpOps8/0VdR/rZ3wXIKgJG17gkXALpH3YylLrEqAobIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
	b=ClJSVKk+xdPWTw8yRibWTymNM48b+AQdWfj0KrVX+E/P8OFWyRokKqI11BnMoNeHxAgz
	 Gb4r7Qk0mGoRzy7NPXDPnQJuQmlbeHuGJRzDodT3toNmsaKrbRJQbSX8ENmiZe/wgBgZZ
	 NYS9qcX/NMVOn0FhWWacJWLaXsUehdmjY3cdUavkeZaAwZNWUOb0wvFC8kJu9YjQLsce6
	 lgK8tMR+SrUVSkXrxiKS+SR8AqtqQLEiJhA39vDg0fd4AccBghE6Kno4eiDR7N3ZxHg7r
	 vxqBSWLrCnKXZ6OnGAIZ5YlSFoz7JuYTLTpM1Hp2+PJqsFupuMxkMFIc+32hS3K7voA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HABrvapU;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861B4606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 861B4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=HABrvapU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so3741725e9.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 03:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592902; x=1798197702; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=HABrvapUhB+F55VBKksDedP2LeOKCPgPIGdo6gGFBlNoCuirUmoCo5NZFM77mukDrC
         kfuy+YSXdcULJHIrz5if/ERHD6gSlYiPrEz5qD/MPrMojmn/VWFwbvMiE6xHMlnHoVyT
         2ry/jdYVcZydnWEPFuqNnXNZ27s3ab3pdLt1skZIIzpxvKQyAo7Begl9Zim1LQvSvUIY
         +ilB+HMJD5gWAhWfbP9zWuSXTNTGBZkUl3NOlA/NF0KRGFKdCmsV+DG6b69QPYSzo8rB
         ZMr8VhBPJR9FX7jaK0EfPM0WcYC/DrAIaHzyWXh5SVPnkvub/bQj4QA1yFOd1CrKhi6j
         qCLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592902; x=1798197702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=huIsg8SIneKDi8dl42F6yLr6vYqw+BjaNv2RTu+zza47HGa6hzhN4hDBodLe7agTub
         TUHMZkESRk8d5zycFA5oSFXU1HRcQ0WUt8b0Dqb9yQla0zEGzw8nzbvce6BPpfJapA5i
         Rmmez8eDTvsEebSKQU4+0HBYVjSBxO/75O8EsUfdCAzd2Bpixu/8eoJotJNaRfBF16ZH
         SmrN0eBerFnNa82JFb5SSNC+lrAzP+AFBahXMlV92g6QZL3PIYoT05jS5zDRT56L3V52
         UNqq7XT3X+PjjREkGS9lA2Wg/BzAtkS/QYdVZmfZ6VPTmHTF4eVXTlWk9GOya6UmtQhW
         Snfw==
X-Forwarded-Encrypted: i=1; AL+hErHeV2SDfpv+P5yAU0JmQCHsvPF70DiP87EZQC7nmi4u6/rb9Eldqg7B6XiUnS2cUy/5sHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA/ZJbspkEAWYESuUcPWHJg7iRJ9KjE4x1vpWN9fu1ej1heMWO
	REKYE24vgzn3YYAygGquWItlVxOp4FBOLB+uUDGayTO1yJ9rITQE4zNSsXxEohwv0Yw=
X-Gm-Gg: AZFdTZfVgvvv6bgTpEWvm/fIEKHGCnojv2TZtQ0FLvbgJJYyf4y2cc/aKUVV8/svbyL
	pXio6TBv4/dgqFyFSs9K/zGzkZ+MW2NGwhMZ8iMMEegoN7yV6AzduFSD7UpA7utdQbprwD1LY57
	peekYEnq0F4TyJxKq4+mkk3oHwvnEWyaRWwPXOg42t8j6Zlpdh48NOHyzrwo4P51piYH/44vFVN
	i3gzUBI2Yga1Umwm8eYpT3jdW48c5asxuTANQDW6dD5Mq89kbAOMftBGKCRBCajMNtjqPQmKUpZ
	pO+yYjyf5eji1y4UHmYTgFclT9dsGehwbCMSW4zXA6rhdkTTWB7C5iNK7LN/8XFkxhE0GTVPot8
	2EeDn+X3vcaiboe+GOTUmNJDi7GHE4al0BH/eIfUJ8Fo2wMidZW4ouXGBkFnfuJ7JDXZJXbuBOA
	nVW427bW10cnRK9uvy9WwxudXXrILLtug6KBx2NUSKz+Tchy5h/wgm1RgAJL9qzjOd3aDVgwjkp
	R9KccO3Bo1VyLUWYLWnXW5aQWmqxuWjoEXV4s2lTDzpVHCWkTNeD8qedU9aryAdcmxhkQMwhK6v
	PyUtQSHT2mYGz5aBC2JNyBClXbd4Hs4LgHKS8AGBDw==
X-Received: by 2002:a05:600c:2d2:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bd98fec4a5mr103954215e9.4.1797592901809;
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm20240493f8f.7.2026.12.18.03.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:07 +0300
Subject: [PATCH 5/5] KVM: arm64: vgic-v5: Read the VM id after the init
 check when saving ISTs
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
Message-Id: <20261218-vgic-setup-v1-5-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This is a correctness fix and not a real life fix.

The vgic_v5_irs_save_ists() function has a race condition because it
reads the VM id before it takes kvm->lock and config_lock and checks
vgic_initialized().  A VMM could race KVM_GET_DEVICE_ATTR against
setting KVM_DEV_ARM_VGIC_CTRL_INIT.  The vm_id would be read as 0xffff,
but then the other thread finishes the init and vgic_initialized()
returns true.

A VMM which does this gets what it deserves.  But the bug is also easy
to fix by only reading the vm_id after the vgic_initialized() check has
passed.

Fixes: f9846846c4df ("KVM: arm64: gic-v5: Implement save/restore mechanisms for ISTs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..a7604256fe80 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1388,7 +1388,7 @@ static int vgic_v5_validate_ist_attr(struct kvm *kvm,
 int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 {
 	struct kvm_vgic_v5_ist ist_attr;
-	u16 vm_id = vgic_v5_vm_id(kvm);
+	u16 vm_id;
 	u32 statusr;
 	int ret = 0;
 
@@ -1406,6 +1406,8 @@ int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 		goto out_unlock;
 	}
 
+	vm_id = vgic_v5_vm_id(kvm);
+
 	ret = vgic_v5_copy_ist_attr(attr, &ist_attr);
 	if (ret)
 		goto out_unlock;

-- 
2.53.0

