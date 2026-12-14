Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275189;
	b=hLvTWjxZlALBJ+t9Njz5mN27mDPxj7jAOY9EtCK/q6J/EZIajKJA8U6+MOuQ3Hw+ywSI
	 opao1IH5b6nYyyhQYgXWY/TeczwzfIGx9yvdFNc9iMHxWTV0SRySOsjEPmLoLE4bGbe1g
	 C2Q/dNoH4aT8lBB6ZUEywrWgu5K21S5pl9DFTq9Qdsqg6p3EcsorU6BiQaReRT+26X4cR
	 qBc0fp2F77zbKHmNeBUIbqMiw+few4HOEgXbkZByhVoScIoIJ5tIRw4dMsly1koYEaKjS
	 j4bBpRq9jRwstfI//MgYc96kFjGnSF1ckeacLhW/yqA9UTZa/Oba1HXnOdanWrAAhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
	b=hBc0LK3M+tTF5NjeegcM0BOHF+E9+M1tMNGyJei/TCSSEJsvjBS4r3UkVDYOkQdv0CNY
	 G1iSclcbyJvEkNJzaiFpDoomuu76urryjD8mcMxOyRxgh54LewNXbtU7uDf47WIL+tn28
	 MVcMCuEVT8pLovuUf93Ksk8qJ75pU5PJHF5CU++2ddZuAcuo3IbPD6VC91HOOncHYM83C
	 K5cIv/jxDXW1yBylx7WVRmAe9gjzh8lYlIZi+wtQQTpLtV5om0PudEPZWUrAOayY+RnUE
	 B73MUIg44r7ik/n3K4UVtuOwQwqoMfAAj4f2WoG8Z/cIgipc9YKPvzoQcEkmccAr6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391E3606A696
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 19:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391E3606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oCBGg3RF
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8645199e265so3935862a34.2
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 11:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275188; x=1797879988; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=oCBGg3RFftZizfqvHYKtOyi+6jUo0kmaIx3BrYWo67YvBHWmz6P/65jjXRu4kZl62b
         0gOoWVIk6Eaxq+KSqcumWIeEvFHRS56soEmMEdMjWfzxeupjTcjOEGVjbiBOIWT6ClXa
         nCiCsUtfsk58EcX3sR/uAEz7XZQ1w70WT+zbu4/LlALfOYoIb/4mhlCrO9ORo+zMSwiY
         jGS4HtQqduD57X52MMBvWCPP0G9JhNKddPNLlWJM7JFp2hFbRpeoQmk/i1vlLjwclxFj
         xg1KVZTO7zUu5R15ZGijr7qQFci2JYR+ne8BTA0gR/2y9Pyt1jo3gyuTGRDQxnfH1+HP
         Mr4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275188; x=1797879988;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcYT4CI3yFOqQaunYEME2wgU4mhp37MacdbMnHic2s4=;
        b=xkL6HBiDGgJZzvjynUypOmhbx/9DU3BMnudlUcrZ+4h6fYKizQTTfETqS4l7EuKjwG
         CUqwKdRl6w4g5pAw1TJAZKjHPh/CGILo4jfe8vsz3Q5y/LFVqctYOITR9sW6eJr2rS6R
         +IaUQP92eBW1gQOktVus+DGnU8FkXzSxeRCsw8pqLXUX6CiY5FxWo94DInLtTgfzZb4G
         6zchVE/Hb0f4EKuA1FK6sOE8Rjeau+IDZlDkwtIQkSbLtOyvS6w19LOwL5YUpW/6ACAl
         AUm5APRS4Vevz/wFvs4nUlh7VOkOHuHXED2mtRq2URVzp01XHHU9zXw+T8RfgfdijR1y
         Njpw==
X-Forwarded-Encrypted: i=1; AL+hErFlxMydi73s8VcfH8//Ituwx7wLbZJL2+PvYmwS0GmUbgd0gV6GgNhE40289zu1+KuaU2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rNWv8Sd4jkKwhZGdnmiM2ZsJAQ/P1Qw9h+ZoFLwBNGDccntz0
	LnbWTXIr79DSc4sfXLyDXh5hhbhDVMSdV4UfmOjD5iKclVJ5tWzY2IiLx+i9mIrGVa3HTaWsfEJ
	3ndiTCvx0hA==
X-Received: from iokk11-n2.prod.google.com ([2002:a05:6602:830b:20b0:9c4:1f4b:e117])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a4a:e70b:0:b0:71b:cf7c:6062
 with SMTP id 006d021491bc7-71c6b61545emr3637294eaf.69.1797275188017; Mon, 14
 Dec 2026 11:06:28 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:12 -0800
In-Reply-To: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-2-bab31945668e@google.com>
Subject: [PATCH 2/2] vfio: selftests: Document kernel configuration fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

Documentation/driver-api/vfio-selftests.rst describes how to pick and set
up devices and run the suite, but does not mention how to configure a
kernel with the required VFIO and IOMMU options.

Add a "Kernel Configuration" subsection under "Running Tests" documenting
tools/testing/selftests/vfio/config and the architecture-specific
fragments, along with how to merge them via scripts/kconfig/merge_config.sh
or "make kselftest-merge".

Signed-off-by: Vipin Sharma <vipinsh@google.com>
---
 Documentation/driver-api/vfio-selftests.rst | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/driver-api/vfio-selftests.rst b/Documentation/driver-api/vfio-selftests.rst
index 06e1e70f4416..936babeb84fa 100644
--- a/Documentation/driver-api/vfio-selftests.rst
+++ b/Documentation/driver-api/vfio-selftests.rst
@@ -24,6 +24,24 @@ Running VFIO selftests requires a device bound to the ``vfio-pci`` driver.
 There are scripts in ``tools/testing/selftests/vfio/scripts/`` to help with
 setting one up.
 
+Kernel Configuration
+--------------------
+
+The kernel configuration options required to run VFIO selftests are listed in
+``tools/testing/selftests/vfio/config`` along with architecture-specific
+fragments (``config.x86_64``, ``config.aarch64``).
+
+To merge them into an existing ``.config``, run:
+
+.. code-block:: sh
+
+    scripts/kconfig/merge_config.sh .config \
+        tools/testing/selftests/vfio/config \
+        tools/testing/selftests/vfio/config.$(uname -m)
+
+Alternatively, ``make kselftest-merge`` merges the config fragments for all
+selftest targets, including VFIO.
+
 Picking a Device
 ----------------
 

-- 
2.56.1.987.g2ec0ab4260-goog

