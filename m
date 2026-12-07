Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655336;
	b=YwjzUTnrS6ixf5P64XksFoK/kd1AeMkFKgz8EefIZf91S3I9apz2JRMcIRqeh9QPYvZV
	 c9AwEb3CHyOa/QRY4rtCb6fEzhvDEHZVN2Pon01a+cacB9mOymNH/sdJvNf5S+5ZTE2H9
	 xaZ1aa8QVkPEuieO/h/jwR1OxKH4DvNqGQoXM7S29uxF6gTvTYwhbDs4U1ml2qmj6+5ed
	 a+tonddvBdoYlrLW5DS9Mim00G/RTqfzYfQHe7DinUDCN03cfUNsrQsF55gGL8PbPFen3
	 OQ4a5ub8q22zixWOSRSQ5lFN3xFcfPIg5cgMbUDUJ3hb97Car+WAozskvdUx4dFcNLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655336;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
	b=QhPPX3YsL3ilhegeqFbcwg2sDXZOijN4+m2nGnMry7/K80XxNY/+v6IXIZLpuS/ihQUm
	 xvTEo4//to7zW4RXmgDsQTG1HeiBqVqjf2QZiSmwIeVVCYcTYavfobFkbxNe7kB2nwSeK
	 tm1VMZkFIvpPCm8R/HTvGXpxxB/2vBTZOobL6sXwbAZB0MueGRiN5qHikXROiYKp59bGR
	 zweoHxtQ4+rE5m8Xspm5nQppqsBHwBNj4yvTsxeWLqBpQzAeYGthwx2aAFfOfPDU5fNZh
	 523eCSOVC6hdzttzeoS82a8uzDaIZZFB4t8EOxjONaOjRis+ivbx9JRQyC03fZObpsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uhz0yfeV;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aUcwYagJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202DB606A69F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 14:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202DB606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Uhz0yfeV;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aUcwYagJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796655332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
	b=Uhz0yfeVP1ZwDCYz/ycZ0HyLWFSdlRCRPVDFeOcvSwscA1IlMtkI+2W+Ldqxih9Y5AffDT
	GxbqmNpygmOIzwnVglxBtnCEwFjvXIPl6bUfMxmn2QxzQM5LiQH+ThDvtFxTzd+oflJOTl
	2crNlPUyFSMTZILDJ2xLjJLKM9enC2o=
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com
 [74.125.82.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-12-y_fVx5OrO0aPrbIwKo7C4w-1; Mon, 7 Dec 2026 14:55:28 +0000
X-MC-Unique: y_fVx5OrO0aPrbIwKo7C4w-1
X-Mimecast-MFC-AGG-ID: y_fVx5OrO0aPrbIwKo7C4w_1796655328
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5e0a8cdso3287855c88.0
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 06:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796655328; x=1797260128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
        b=aUcwYagJF4i9/dg9QK+eqfEHbdGi/NOvS+OVD696ZcI/Kup3GialkEiafFs7o6PpYY
         DcffmCw7Z3MGawU/NCTcQf32WNkCByG1mGgP2cS7/ey7LTOA/ewOpuAg0zKnJBlY4Z8o
         pABb8HJwPEWa6ISiBxahNYxFQHDkYZ2JVegPeh5yJhKEIuALggiJHAGf6+HWBH2O5mcJ
         V1hOi6YaWUsZ9TlFUjkE10z19rpU2JZ0ecX3ULfOamyE3XwWYh+P9FgFZcGEwdHNL16a
         CVwZbHMaq9bLS3jgry5827LJCcGllTp1WB8dMdofsdEvc5hC5XxizTn0SvUlTXOYzkmm
         86mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655328; x=1797260128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwU42RUPRrDC+S8SXdzaOHVielzyRLO/1+Wd7Pi/zOQ=;
        b=RgJmpTVOrlvuIJzmzDf65jjhLHDH9wAZWm5Bjv2gqRE0WE8NHvdewOM5LoXzZQqpzN
         hnFq9vuj0dzR+yt38FXK11qLCRkXWgWzQxzTwwKGHl72WHOJUu8JlxyD60Ie2S0yClzh
         sXZvpVtXxcrOaWbElWF1y6V9kV9pfxPMUQsxMd8BJpX3T7Ab5tY0NcG6uIsVJUA70rmV
         cL68mIocQzs7rI9/fWlJJBU7GPq4xJuRBtYQLeNaj5T0W4b3WdfVhHPLtXnBM4dl1oU9
         jy/iFFnQwdvklPZSI6hn7zoMzwWAn+kSvZFGPIHzovWtt2B3eDFJReHzmW7hox1dNWtl
         v0Ow==
X-Forwarded-Encrypted: i=1; AL+hErH+yzXC19SyniPIFT+6EdEAZJ7QI54aGndsqg9yKHvtV+qEEN1JmT6Ot+x+cSI7+Wpthmo=@vger.kernel.org
X-Gm-Message-State: APuU4Z94JqKF8iNQ/LHsMbsNyOE83TzMTANISfBpbX0M19EK9XIlGcg9
	aOFbplwOjRGLFJFLOz6ehc6WNa3ywyfdZhDP6u4ccJy+xLEKhkiEXsh63vg9OpuC9MmNk9mzfxe
	6D+y7cIsKmXOnql2UkkmHP8pubeqtVot5HJ7H3FU0tjE5dTpjOlvlxQ==
X-Gm-Gg: AZFdTZcqVb+IJbZME6/TjThCtsaXEEQMNjapogNNYsxXwSS9YXh3hyLB1apDEKVYLqU
	luLG9PkJNAB/IVm7Z3SEvZpLhovzVrSjZeWYZtSzUn8FVn/nhty+X8HmDNVCfzo9Be6YSPuoLPY
	ltP0VgxkfV3z6dYa0GJ4GfBtDvLgqFfH4eTM4ThJcoJLKcyxTZxyHD5zHAYmT0xkq0TX90pCn2l
	CHPAG29oAtcc2tHYkonSXrj7V7rouXxKYlATATEIgsuAedzALuWaAHu+UJs3hsLL5zYsq0Zhu3+
	u4k2Xfb4xY0wb4Syq1jlekqGKdEQ6RxzFcI6Iu1Iz58ugjOnbJcEJXMK4mYDpz/BlfD/lZW8qsz
	xtv8yPjZNhTr6DFsMjQ01pp9HhTawBVZ+EiSmQd1wMU0iGpShp3a0hboUoNYUA/fixlSjzRFPes
	GQmQyK9h7W3Q==
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b5d70de060mr10134055c88.16.1796655327462;
        Mon, 07 Dec 2026 06:55:27 -0800 (PST)
X-Received: by 2002:a05:701a:c9e2:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b5d70de060mr10134028c88.16.1796655326903;
        Mon, 07 Dec 2026 06:55:26 -0800 (PST)
Received: from ani-lenovo.lan ([106.219.132.228])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm36750505c88.4.2026.12.07.06.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:55:26 -0800 (PST)
From: Ani Sinha <anisinha@redhat.com>
To: Paolo Bonzini <pbonzini@redhat.com>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	Zhao Liu <zhao1.liu@intel.com>
Cc: Ani Sinha <anisinha@redhat.com>,
	qemu-trivial@nongnu.org,
	kvm@vger.kernel.org,
	qemu-devel@nongnu.org
Subject: [PATCH 1/3] sev: cosmetic - add a comment explaining inspection of vm state
Date: Mon,  7 Dec 2026 20:24:25 +0530
Message-ID: <20261207145431.51847-2-anisinha@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207145431.51847-1-anisinha@redhat.com>
References: <20261207145431.51847-1-anisinha@redhat.com>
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

A comment is added that helps to clarify why we are inspecting the guest state
from a function that is called during the sev guest reset.

CC: qemu-trivial@nongnu.org
Signed-off-by: Ani Sinha <anisinha@redhat.com>
---
 target/i386/sev.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/target/i386/sev.c b/target/i386/sev.c
index 604c2255ac..aee771f692 100644
--- a/target/i386/sev.c
+++ b/target/i386/sev.c
@@ -2063,6 +2063,22 @@ static void sev_handle_reset(Object *obj, ResetType type)
     SevCommonState *sev_common = SEV_COMMON(MACHINE(qdev_get_machine())->cgs);
     SevCommonStateClass *klass = SEV_COMMON_GET_CLASS(sev_common);
 
+    /*
+     * This callback is meant to be executed only for sev-es and sev-snp
+     * guests that are being reset. When the confidential guest is
+     * first initialized, the reset callback is called from
+     * qemu_machine_creation_done() -> qdev_machine_creation_done() ->
+     * qemu_system_reset() -> pc_machine_reset() -> qemu_devices_reset()
+     * At that point, qmp_x_exit_preconfig() -> qmp_cont() -> vm_start()
+     * has not been called yet, so the state of the VM is not in running state
+     * yet.
+     * Therefore, this check makes sure that this function bails out in this
+     * case.
+     * launch_finish() in vm initialization case is called from
+     * qpm_cont() -> vm_start() -> vm_prepare_start() -> vm_state_notify()
+     * which calls handlers registered using qemu_add_vm_change_state_handler()
+     * including sev_vm_state_change().
+     */
     if (!runstate_is_running()) {
         return;
     }
-- 
2.56.0

