Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259043;
	b=h7H4Vy+MZzUtZ1SPQQMPPtqhrnA8UnZ9cRKhFCjHmGRRHk00LaWtc/ic1GSSpqb6FBBn
	 deGde+jRs5cMR4kaSb3uJjWlV1HUzpbMgZGI5pAi5sgvUHr7G6Q4bYYVKGQpa4AHAlSpK
	 laYaMqJjFfryX20wZZUR9AZgH2xw18XGbmxJX1+taVqAy7sLwLQSuVnBc9OB2ykU8B2vR
	 b9n1wgBzPC95bIHtnqYUpg/5Kk3BF7WdWeS0jUUB0FqlIyDwrJ/7BA8Mqpbjf0UAU60Gx
	 qF9WAR81KgVgWoAJ46W1VPMXorkIb7sgLroxgIJuE7zwLFGWYV5tgp+XXelo+S8PkDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259043;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:X-Mutt-Fcc;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=iieeInIhN0ngPclteFMXGeoji5ReXYcMd+K4uK/yAe3+jGXHTU2ryg8alRIv9WPAyEOs
	 k4ZBrWiSNLNSWETES8/yBCQrBvCvlLZHyJ6VU4wWSTL/jgNL7vjdkVTNfVEr5ncStGmYU
	 ksvJxcBTz/2ZsD8JOSS1xepDDdRan2ehGI9FVdsATl17SuHANpp/x8/q3G1OtFvoUcTzI
	 Jn1LgXzm4DDIdc0eJcCo7XElLCiujkTgd2CBlWVOASY8ohRbIdHiPQaWekCIPzGc1QPLU
	 LNN7TWEu6nL9WBGjYSIhOYUUlpDbaBojJhMlBNMU/tUdzTJQ+qD1/cV11p2KBLBaGsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pn1+NP2K;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECA7606A32C
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 00:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BECA7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Pn1+NP2K;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gUIZ0mb8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796259041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=Pn1+NP2KLLmthacon8d+IeZnvZBFE+V4smrylD8wk0zqKyo0n43P6qkeWPMF2izmH9bQ99
	VbPhkDuknlxuRRh8VKbsouWz9RCkkKdlREU6+8KrjTqH8y9XIS7lqdoLY82p5ACBdGCoZZ
	cxqWJjWxFnIeBYWvlqByN89GTvRt7N4=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-xfcY_B96NtmScdC-thnEbg-1; Thu, 3 Dec 2026 00:50:40 +0000
X-MC-Unique: xfcY_B96NtmScdC-thnEbg-1
X-Mimecast-MFC-AGG-ID: xfcY_B96NtmScdC-thnEbg_1796259039
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so114271585e9.0
        for <kvm@vger.kernel.org>; Wed, 02 Dec 2026 16:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796259039; x=1796863839; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=gUIZ0mb8F0YJcZBkD3jQ8pu7YISsK7FYcq1nYNKzuWnXe3FJw0JOV+P6V4MigxkEyI
         hbSol5YV2LM60pgr1ilbSTOUlQHLAsHS2Nm+TI06lzyqI8Q4qJoURjGmXUakKP927DP9
         26HDnR/xZ0jvrXALlt6UeaBC8n7OUZUlepBSX3nMxaHx+MoBSb8kcWePXQqFjPpufLyF
         lamNlUgDAuS/RMlRSt4FBnESKJfo4Gi9eK+pQeXwm3OWf0U1vV/q3OJNjko+a62i0t4V
         fFaPTqUXylR3yaTDYIK0g+BTrf+Ta3zcpRPrZI+ZVdVFzTQWgF1Sc/Z4mXvyEA+8oGH6
         mIuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259039; x=1796863839;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=VR4M3GNRmeNBVygQmSXP9G5K+4gWJceLgUQ4wfSpiCzEh9Dr4cj5iFY7BVvxCxbA0Y
         7uOGBZawvFZxt+Ug8FNtcc4cmeng9eS4smX/yRtWI946g2OTIr92ksDQP4TM5kNSvgvI
         CAd8ZXYlaxupjdgJMFYLQI0mgtZGf4tkfonExxsR59hXNb0VPGiXpp18+0T4J0+HVo8q
         pMWcgM7mylNvOZ4sVu1mYuK4tGT/yFfaxh8rsIj3jcI5kxFJU5rh6+n2ZgwGCWTEZZT3
         qJ+QFola9lZWXb49ij00FhXsv0ryTe58BUi7j0TfaqfiYlxkwp8A04VCcg+x3ntMI0TR
         AbpA==
X-Gm-Message-State: APuU4Z8g7ksA6OxFAfk5hxTzsuKsuvDIUcOGWzpbT3dNECgFOpmR5sZ/
	zVxmgjvi+VC0fI4p34uUAnQLVLM8I9F7LkayaafJQr5ZaaBHrmqdbw3zb02DXBeBX1I5xnNo4+j
	P3Et+WirhFEVhu10CgfNMoZMRmXbffXnuTkLp7iKs6zD0y8agiKBpIw==
X-Gm-Gg: AZFdTZdOC3Jnz53qMle+wP7ZtlOBUMeD7nGHTtiJoIF6q1/SFK24H3TMHTaP9aDaX8U
	kC8b9SHgtxYiR8mZyAVIoyZfGwixNWGOeZnO/oyt3k1nqwdPdLgld8Z2Ni3c9JLzitZUDGLFOpX
	De5EomZCNLUWl11cte8RgdkE+0GUsBRyzdU8WULIrwmgbOGUf7Sas/oIJQMur04H1c8ZPb3ehM3
	0HJIBVIc4EImGxIin+UtSJj+xeRi6tmQDtONlDjxC0YAC+lNY7LAixLk8QFrHHovCg5rwvVAh5/
	HMBoRuwcPUXincSvS8tgLgEjJ/UINAGSQ3kAB5ucuQRYKrGY+xHiGnPOISoSCsUGVkBQ7OPPnWE
	H8H3r4OT9xvtHEvM1nDo4BgC6JIT0whZnIFSpHhnh8A==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265695e9.11.1796259039103;
        Wed, 02 Dec 2026 16:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265525e9.11.1796259038581;
        Wed, 02 Dec 2026 16:50:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm29315715e9.6.2026.12.02.16.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:50:37 -0800 (PST)
Date: Wed, 2 Dec 2026 19:50:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me,
	jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com,
	stable@vger.kernel.org
Subject: [GIT PULL] vhost: bugfix
Message-ID: <20261202195035-mutt-send-email-mst@kernel.org>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Mutt-Fcc: =sent

The following changes since commit b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

----------------------------------------------------------------
vhost: bugfix

Another high priority bugfix. Working on more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Michael S. Tsirkin (2):
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

 drivers/vhost/vhost.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)
