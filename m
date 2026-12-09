Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807473;
	b=tBHOn5iOKEKYCyoLw7FVWnnbtmhL5PegBkbMpHG+00jfmCs5vpnzxfc109eSvGr0t7rE
	 HpGbzKzntkpQQLbr1A8cajCEHndp3Gt+hQWWeThNJz+i6lC9bH+YQmGg1NEslafh2yrqB
	 gKOusiURfjznnX5MI4r2VJ1HzegtvR4dKKcq/Qqpmr9VhMYcGJGA75b8OQM/7n69JNsWF
	 9ccBxNYYdmZxV80tusWI37BoEW+QaD9vbIz6QQcr1LQXvJj1JO7ky583nKlie83hn4VNa
	 MXtVHPaA0xkz7fv6u9hTyllngABr5YlOISioyrpcgpaVkGdjqCC/3b7nTM1cGlC481w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
	b=ZpH7ZM0PPEhmqAbXTQ9PX7fwFYhBM8RzpF6QDhPI9f0rIAxHj6J2MMHDXFiuah/bdjhR
	 ZTkhdv2rPSjowAx1sNKQuYueV68QHNgIxSpx93dYu42DXoSeL7x8/s49JN7SsTdm1fq6E
	 jiWWdkME78aYjSWFwp52rRfythlOeZk07B8Kln6260R/okwvUCf+hOffFAiBcNW9Ps3iP
	 hEgif9qS+KBmvsbX1iRRkyg6DuZtU9Bq+lMEd1uFYLKcN4mlgygm2Bj5FgAWbxJat95fd
	 9ZjYcNAEOkxvN6aPsAHt0jm/YLObTiHmC+QyEDXoHPiqhkGhCjGqecZ0fSITHbCRsNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N/i6oKBG";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD87F606A33A
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 09:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD87F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N/i6oKBG
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1289550c88.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 01:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807472; x=1797412272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=N/i6oKBGU2sy6S8NCQJ6RaY/os5fxM9WEfSdB2+DSUjG60Pe+1NUucl9TY7bqRc8Hm
         lEemNf1vrKKedlozmbZUCaeMGxJOj/SQluiwTHFdj3ZahWnAFDGV8aLYrGC3llIQzCaK
         gVqnSGyz92Vu1I1E/oRq89heNVDevVlWrrvqUwVLqyXDuFwdeh0sAbal/4xYAS81ObaS
         jzU+8+F84iC1u01i0N0pEZIV4xFGMRADyncdi0d+gOLye23BN3TgZNSWysE9VFA+GUj6
         qNAlStrsNbexE2lrUZCItWE0Us6guN0gbfXizydXVmgXfMjcRqrSlO1+UHmBQQTjcCqn
         9m3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807472; x=1797412272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V7DrxJHBjM1epAwEXs1i1M3trn8sy2cVgPGw6rmqIq0=;
        b=ubvRrkS5VBKGfqzX8F4QgwAhw6c4kbtHjBSezViThh6bhtgp1qoOrIvpMpmCjOEB78
         yhAn4nVZJFvcVtQ8bDQdtSeiD1IR7a0f8zDPPVmlpGZ0Nd48dG1wy2/cK9CkKdmzGAgX
         NVGjJA1EKYwd18f3QqdwbnM8ANyPRsalLlrRhXKhmNBTPdianJh7tFULjZYC/IkIERvR
         QokWkaUsUm5k6tq1w8syDFZZH8Zb0DTslRJGu3DVBKLit6XD8FwvV4m0DKWUsY6X/UiZ
         s/JTZr1na7g5tnlhFXbYsahHD+yz7K3qcrvK7YLmrE3Fqj/Sx8DFzVTTWxotWERc/U/V
         4XJA==
X-Forwarded-Encrypted: i=1; AL+hErGALRzheKZDo+V7qTbyrtsUUKCqK5CWCSUpSoNtgtIrY7lVDrImOOw3kF56kXL0ifEX9NI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jcNZ7BCThm7lmm+7gtCEYmOq7O6bm+Cy5Uo2IZ7/na2BORewY
	1CKxTj10KDbl0iDTHVD/2jR5rnQdEJ51hUmDjrOJ8nLQtImsLbT8vf3X
X-Gm-Gg: AZFdTZfUbVQXKL620M6lOT/U2vIIiRNVPmIkL0QrTdCU6ZsVP7d5zuyrvW28oDLcI7G
	Xa8GEQmTZG8yPgSgYbJXhF0HkoJd9/nUZqHc+s5TkSpiE3IwrjP7TIYZs32mg76HWLcLl5hiUSO
	/PAYDRrevXPprof9MVI3NSm/l5XFUJ1G30xICPqvuiE+aiLt4GpP7sk4Yn9mpcBwb1YRf9CTRMv
	aIqVoRyObps00WcmR5TFt8A9GI00laueIn/MkPvinc2LyVpcEyQo+zWTyT3sPVnz0MHKNoYsvEF
	NxSQ5C/QkeHzLK5KF0k+ZYKC3uYzZQOAtoF+mxd69Xqnk/XFe0PPhfWcUcGlqxqFj3WVnlehLjs
	/8GLGxPYd0aIvY1FAhjYwH+kfL8oo7LN5ckz+rMO4DGlMjCq8XIDGfk1eeXPiY9USGuv9XWFzV0
	m7UMcwJkSOlCffFaP7s9UF5r2lErPOguo5wPI+c6+KzPPz5N1WegjsWPNmloDGuQB+X8vL+y8XW
	zlOSSw4C4dtEPk5+a0JUC+vuiTi936xcvnOuOnd/ebsvc2Fqc6OPElaf0VmwSFeY+1kVF1XFUgd
	FVM412wqwP0WY8txFXnwoH2lMRSHtsBo2oFjSIxLBA==
X-Received: by 2002:a05:7022:b1cb:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b5fe889f57mr1800173c88.16.1796807471996;
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
Received: from 10-86-26-218.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm13227006eec.3.2026.12.09.01.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:11:11 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] KVM: selftests: Clean up in stats_test() when no stats are defined
Date: Wed,  9 Dec 2026 14:38:59 +0530
Message-ID: <20261209090859.205245-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209090859.205245-1-gokul02k@gmail.com>
References: <20261209090859.205245-1-gokul02k@gmail.com>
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

stats_test() allocates the id string before it sanity checks the header,
and returns early if the kernel reports no stats descriptors. That
return skips the cleanup at the end of the function, so the id string is
not freed and the stats fd is not closed. The callers hand stats_test()
a descriptor that nothing else closes.

Jump to the end of the function instead, to a label placed after the
frees of stats_desc and stats_data, which are not allocated yet at that
point.

The id string has leaked since the test was added, and the fd since
stats_test() took over closing it from its callers.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Fixes: 87d53582bc8b ("KVM: selftests: Clean up stats fd in common stats_test() helper")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..87543b95fd60 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,7 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
-		return;
+		goto out;
 	}
 	/*
 	 * The descriptor and data offsets must be valid, they must not overlap
@@ -164,6 +164,7 @@ static void stats_test(int stats_fd)
 
 	free(stats_data);
 	free(stats_desc);
+out:
 	free(id);
 
 	close(stats_fd);
-- 
2.54.0


