Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116022;
	b=MHoGeIr+z22eZW5kRLgBJpzfZWHMQHi1MOP6agVGoC6q4P+iDhrnAgJq2XH+sWxy8tJi
	 rlkkokbqJn8Fnk6TA7Or3mGwf7I8n44LwlQ6eXuI2r3u58h9j3p1btr+ySKuLvKiLce07
	 4jdEHQ/im5x3qgZluNDz3NOE0Pztn43i4Q1Y/AUKCRdEjkXwjKgKu9dZRQ9bNuuachvDG
	 z9u9mlkG8wQGwMDFc15cicAF1aG9w8KvGvnAay8fi88SzeYIV0KUspt1Mq7tMI1dVZybW
	 oPtvk8lfubf+y62mHahA/dVm+ZTb7J5BXLOYg7uO9Lm3JakR5ml307W4dL+Pg7jJS8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
	b=1qeoAt/IvifjufVwVK+riJVVqFW+2aT+OydndmL/g0gdyicZsoIsYnR55dCGKcJTivLj
	 S95F7JacvB6kgaW6SiptnzJKX1KPH4/jZjyl6AHzmavZw5nuY4jKQEMqQSmY3ldv2om2Q
	 GHGtioEdYWWPSNSbksI+6O2hACUiUAv+zoru6DiuYDdauhrxQEMMFdE5NsK4dY8gwAkK2
	 mbF7eLTkeuqgV/6YUIr/9v0LM8etKEQjlsfTHUfDBTf7XNiEWjapRpC/nggkWa7wN6xWI
	 mYQhmz/aaajGyiCsx1F4KdIf/Vm6DzfvETUBhirOiaYRsOKqjw2iOqZbTTEruP9J/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F55606A329
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 09:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F55606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kekl3hkh
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so21640876eec.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 01:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796116021; x=1796720821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=kekl3hkhkrc1kIu22aYLYOejWw6iBC2urQR/Q6mXbJ+TBzcXA4zIVqi9JgEiQxCq5Q
         OCvYlmlxwtDFFeCQGv7spn0oeoyx0rmsQlb50Npp95vGTbsRukK3bB6dbH+ld7Baffkl
         UFVfRf9y3Xr8XWoNFkTA19Le0jLMd/e2pFRtnoPnQm4vQaJdr1kdyCZ5Au8zaz6jQ2v1
         93v73Z8BSRaBsI/tw9DaPTTTF5hNEPy7vXOYATAYlFSa3pa827OiDw3VUC6KPCoV2geJ
         3TIGOVErP6MdKHTa3qF22SxPW5PoG6stwDgjUD4BgiA6GXDrjvN21k+Obo+z/bHeyMfk
         D++g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116021; x=1796720821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cUqAgbtUK4hAuMc2t2hK1F38PRBuILhgXfGs91LTZn0=;
        b=eCVaw+MLw4wxUtl40C1Ckn5bbu/fK+5FQBl/b5RMsI/VgIb773X5mrNmQmAFa/fwUD
         uXaX4yn1VLlcuGDBLJaemdoLl2F7AkHpJbXfw1Gn848N4GQ7XwUCNw7Gf/cWnqXWio+K
         y684O30eid3niuBlxSmRwRllzmZB7apCNEKRQAa/YKvdSW3y/c9ZATmCOHNBSEpoG0+Y
         O3hvvkPNHp/EX/yvdlxdAS1B0pFZ6R771BQyJUExMc6Lmlha5YbZe2JYYIDh5WL4KMoQ
         0q8LkJYEecQmNKL02jiK5HUWurU4LGImVHHuSqPmpn408oyUfOkVNHcJTYHsJMx71Z9H
         h1Pw==
X-Forwarded-Encrypted: i=1; AL+hErHMv1ZRfioRQgxfWSt+IQyFvbEM7G4jOjZ8FYAWHrQdQekanAQ8RSjt5nrO84tDwo3QhvY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9neJqRbLjHPIRo06T0IlKcazGTrFijJsg+vYKDEhJJi3oWf0Dn
	4RSG8F0zK6/atzf/BuyiyfGV1sZq51kJhUdet0RTu3xD7gz2v1wwu5FH
X-Gm-Gg: AZFdTZfvvkJsbH1G/DdW8z5qozXc5OyCtim6A5Eg5Xj8Y8IFnRINoPFc5n1Kn8CrHdf
	s3ea0BpvgdBsdGuGjmXoG4fBwIc8s/q6F93arDtKHvdvdGYxgNJ2rTdtC/60J1yVVqk0F1arYKq
	2tIPH/1te1Z7lA5VPWypqhu3LkZ+EhhkpFl6L3RZ9J6NgTAYZuxwNfkUPszYOIGJjRdqh+DGB7y
	LRF+d0uhKTV4P45moRxxOOGMlKfai1tcK8tm/ZppsStyXIdmT6EqoCyNu+Qmr7mCydYsgDrajpG
	8RYNuxSCvZDYqFH2nnRws/I6RMncOy1z8SmxyNIkqQ7eAgNU+sMwqxW79gCnrnrmq5uPJcB6Fn4
	A1p8XFlXx4zKzPw6tA46xdQCdbOV+LXCTqDivCVtKgaXThyA++yJHY0izblU5zlm3eal3771ZHz
	fRhE2QiShgCpIz08ppHms66foisotUtq4VTAfIiwJMNslNqRkrjELHaGaEON6az2m3fb/cA1xJ9
	Uy7xCq+R3ruJbvdOdjt0y4QIPhQIJYxgO4eQqQfZNmNbFlDyT2fLxJrxt60LY3sOtEMzInqmYHN
	p9mRs7O1kLuUEbwPBiVHb9E3f4oJ+iFDsEuoKRPq9g==
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr28450947eec.36.1796116021304;
        Tue, 01 Dec 2026 01:07:01 -0800 (PST)
Received: from 10-86-27-207.ban-spse ([165.204.217.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm68131562eec.17.2026.12.01.01.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:00 -0800 (PST)
From: Gokul K <gokul02k@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	kvm@vger.kernel.org
Cc: Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Peter Gonda <pgonda@google.com>,
	Jing Zhang <jingzhangos@google.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] KVM: selftests: Free the stats id string when no stats are defined
Date: Tue,  1 Dec 2026 14:36:32 +0530
Message-ID: <20261201090632.2482795-4-gokul02k@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201090632.2482795-1-gokul02k@gmail.com>
References: <20261201090632.2482795-1-gokul02k@gmail.com>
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
then returns early if the kernel reports no stats descriptors. The normal
path frees id along with stats_desc and stats_data, but this return does
not, so the allocation is lost.

A goto would be wrong here: stats_desc and stats_data are still
uninitialised at this point, and the common exit path frees both. Free the
one live allocation instead.

Fixes: 0b45d58738cd ("KVM: selftests: Add selftest for KVM statistics data binary interface")
Signed-off-by: Gokul K <gokul02k@gmail.com>
---
 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..89ae011ffae9 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -53,6 +53,7 @@ static void stats_test(int stats_fd)
 	/* Sanity check for other fields in header */
 	if (header.num_desc == 0) {
 		ksft_print_msg("No KVM stats defined!\n");
+		free(id);
 		return;
 	}
 	/*
-- 
2.54.0


