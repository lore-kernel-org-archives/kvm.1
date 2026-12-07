Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626526;
	b=cxBUaarmqTkAtfd+gQc30eczIZF9+rUh/j6MOzEcCEJZvpO3oQ4jpVqgcizOUtWlMIJP
	 WbtN9DrUF4RL27DTPZIautzkHOuXiIilwPAGUUnHvifrwlQdS46HDMwEs9/IyCkwfbxsc
	 olo/SVujLeQFkPM9pT7thGH8a4GsxVz9NuaShIcgVLv4Sun7X1hVU2PJkNwl9Y0zc2uym
	 KP/ut6UiiGQMoi29lkNclctTJmKw+1PJiMDNR9HP+fbTewmMhnE5UQP6klLtvdTcH4v6Q
	 1xxRWX02tCXbPQsJJGxYm+KfmPph55SyXw5YBDikNL1A4GUGhHMkbrnQ28Dx3aK+waA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
	b=MLKpcQfORbRuGz3gPaSZvijADdSm1iqPn1K5IZzUBFDNLaTAACK7lHQnnWqHVlvb5P8j
	 ny2MP0epIazYXzg2ZFHVnAAM7FgbhsYk77dUuGii1xm+IaljmfzvV080mjyYAj8CzqXFQ
	 nun1aKtN13lAVbPZWlMrKbIZ60vtKlfa23H8Upf4+Q+sLuNHU/cCzy1IChOSKUONLZFLN
	 Iz5mO6BJwYN+W9WdcfSO574swhshj25qBx9mxH0sezzPvsP/PTrZ8jPCurD2eSZYATScS
	 MheRw+Tw1IA70F0nBz9Gnc6YMwdl9EwK5jHmhpQEU3xW9AeGxITQ/gSHDy14vnrvYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoCDGeTo;
	arc=none smtp.remote-ip=74.125.82.193
Received: from mail-dy1-f193.google.com (mail-dy1-f193.google.com [74.125.82.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36BA9606A31F
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 06:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36BA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WoCDGeTo
Received: by mail-dy1-f193.google.com with SMTP id 5a478bee46e88-386d1859e1cso2919208eec.0
        for <kvm@vger.kernel.org>; Sun, 06 Dec 2026 22:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796626525; x=1797231325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
        b=WoCDGeTokexqHSlb6iZga6yei6zCaOFND4fnVqIZF+L5ZxZbDSrNqnBVAIvDjvH1qH
         1PLPTNQhpOn8KEDjMcCWNJahMdOkGiPeXizFSZNj8kaor6+vXN/1kfXFaJLrrQecKLuq
         UVqrJg/CWGAVGrAbE/B33JumieNlXqH6u7+1Lt44EzUEd/OCZn3sIO8WhKAbimmyi9V7
         CVvYY9AbyVXOyaYaPFwiL6haD/z+xrBmLfagFOQAm19iS52wcO1TzRjDSUD0gToJlVpM
         RJZXvZLAi3aQCJDFn6UPkSZMTFMA19DQhzVyCHaEm7JgvUde4ycSaDO6Z2EBOUE/wnK6
         ygEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796626525; x=1797231325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyY6kcz3KSEy+/6cj0u5YAL+PYDPTh9jA0u1SWMzgaM=;
        b=RaG68JiijmLyG2QQVv8nnIQTy1fXepOtm07F6+wNHTczwakZto8zibpztYSjORCqJK
         uHmHbCeT+ZHNKzHsN6M7HYHWUGDuo1NMFt+S/Cz0uxbNNpGSl3em2EdyAJOFw8OvLL8C
         wUbMeeCkW0tkg02AdVqLlGe4psR9YcJJIhyLZihy/njmSS8G9ju2qGGpzhAwGAeBZ6HO
         ItwYtTj2hE7MDmdQtoyU8dcj9G+bxY5arnDNJvCLYFQZiD4b3RTZjEh9Ii1gnb3oP/JZ
         rYcsYXJaI3VHCAdDLHiI2i9v1spwukWLCmN/DXDUDCDftNmCKPogQ9nJrnwq9CZzsKiu
         7KrA==
X-Forwarded-Encrypted: i=1; AL+hErEoZA1IsoMof7Go76P1HYo/9IqQb+4T021HaZFSWcqXBb5alazs0xSgRe5WQUliPh8982A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUq1g9SVj2drbMB5o5kkCVZYKfP5R+ZJJsqW9o3B0XmoLaqG2d
	6tSsFZPQBAyGC9jhFkYgwU3PFazU2hx+GemEDxh+qBvAukpWLVuXCicR
X-Gm-Gg: AZFdTZeJdOS669r+Ok9N3Xyu+SXt0BmyT8n3FouHoBwZCwVoN644Yju1lG8H1LZ4+Lq
	Yhq0SyH9Nt5Esqlf+MjRGToCfEfEEvG5sM19mnkIkJdh1eh8xEFzo6PJouGJgsWvCHXh2hv74I5
	j1WcOD/8JC8tB2OsNX7ns05Ed0ZpSHP+D7hJPkfwFwVIGgkSHyOlDz2j2k4foxxDZzE5IO3ea60
	UG37hHuTRWlTrDm3gWqgmdBixOOAITdSKfKNLbJo+NwPZ3ytyrEeAdN1sThk0I4iPWbA2sIck+a
	dllr8rlF3Y5EeCszIO/lQVDi9dJ8GW6WvnaASodTA4NI8X/O3Hf5AK1fSpTPNjp3ArsvD+Ut8rZ
	bY8VOmmgv0Ko288wHQdR1CAjKk5M1vaZi/2zdH/faCyyR/5wiBXpqiek6PSFUymiQmc5731Rir5
	rAa0qPeaRWs5xPG1VHGPXyN9c23uzAuGcemh79iIsb4NaOWuxlTFO2jFygZRTsKFRACyRnFXkkt
	J0DXeSiNsN6SnoCLhRRtV7+AbW0jrVrAZd8kKNtZvwNBpkFLJ0pERWgii/W54Yue3ZMElZl290s
	2kK0NdUTqKugMZdYdHFV1bEtlgWcLkvyFKo6tMA6qvOSgcNRyFcmoPXA37z5nPUJA1nIrpsqjFj
	bR7ZNdPTX1cLTWFnymkOwqZQ8AkTr
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr11930948eec.1.1796626525094;
        Sun, 06 Dec 2026 22:55:25 -0800 (PST)
Received: from zihui.lxd ([137.132.218.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm64574029eec.18.2026.12.06.22.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:55:24 -0800 (PST)
From: Zihui Guo <youzih27@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Chao Gao <chao.gao@intel.com>,
	Binbin Wu <binbin.wu@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] KVM: nVMX: Check the event injected into the HLT state on nested VM-Enter
Date: Mon,  7 Dec 2026 06:55:21 +0000
Message-ID: <20261207065521.3639968-1-youzih27@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207063522.3605425-4-youzih27@gmail.com>
References: <20261207063522.3605425-4-youzih27@gmail.com>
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

Right. sync_vmcs02_to_vmcs12() derives guest_activity_state from
vcpu->arch.mp_state, because KVM emulates the HLT state of L2 and never
loads it into vmcs02. I will fix the comment and the changelog in v3,
together with any other review comments.

Thanks,
Zihui
