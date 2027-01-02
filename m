Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858349;
	b=eU7HurrJ/7ZQZimqx7MXoKL5xxngWXXAP3l+QfWJ9oQYHl9Ygzq9NjHAjYhRJH1YANz5
	 0M/pWlXjvqcO1FdTKkuYK6XbOC+jFNLbbz/1dsWP6H6YQ64ehoP4pY49X5CexWW00gRC9
	 iyg18uQskg5LtO1N07iMddetbGSTDrXUx85ctkO5um35FS21Q1YHMBSwTXzIPkf/MqH1W
	 IiSJkmz4vKNkfabIfiEFf+9yxyyyIrSPxWZVfZ4dt579lNlDh2WmhbGiVqX5Wd+q3VhWj
	 Okg4aQPNACl1mCqly0BXlTaTQrO0T8g3odE5Kzxx155kFxP9sDPkgLsSNVfeZwnjD+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858349;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:
	 Feedback-ID:X-SES-Outgoing;
	bh=nW/5/9Z53Xfak+OzhBaani81rw9HyxNiz0PaluP7LvI=;
	b=Rj1UkerywFB/R5eHyk1d+ndKY3UhjaN1rBM254R/0N+EYHLLJ3LlmvxJbIUsuJpj0B12
	 ZKtg3REMDnLBS60PZecw5nFaew1NC+Q4/68qzpnFhIt22TEPnnJ8CVDTupHDRGcnIQygz
	 J3OHFTtMIvwQuYvUF5WrHw68VHJ6dMb6fu/bI3K3srEX3HbekiWzxoQtbiJlaxCWPU43X
	 PM31P9BHeJfaQUH7c1maJ3B15BPPq1cHbwD6MtK8K+bvycynG3j+x2snFrDG+KTcFYeGf
	 lMO4SxA+dxcgXDxKrLE3GK19mJxaVurqxmAl7e5KkZhF/lvED9gTBiqdfWoo9l94jYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=yY7CuCmH;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jOkEVl2x;
	arc=none smtp.remote-ip=54.240.11.139
Received: from a11-139.smtp-out.amazonses.com (a11-139.smtp-out.amazonses.com [54.240.11.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1191C606A68B;
	Sat,  2 Jan 2027 02:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1191C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=yY7CuCmH;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=jOkEVl2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1798858348;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=EDbOoRpkRDI7YZ6gCvorfOIvd9RmRGIJlqBagyeg35k=;
	b=yY7CuCmHvkTS4Tihonc7yg0VaGtnIFR5iMKCdVGrvjBBHkFw61WNsXJ+nZDnowY/
	yk11NgGtLC1PaziGJ/88cj+zPDp0qhjRF7uNjx0LB/ivPuQSpj3QMbnDXE2h+VluylB
	JmIqZIRX+LyrYbvtP79dPHQO86Rys/BS7GAeoZpg=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798858348;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=EDbOoRpkRDI7YZ6gCvorfOIvd9RmRGIJlqBagyeg35k=;
	b=jOkEVl2xLUmacntTvuHqBqO/IxnZHE3Ov/9t88vqSe60sZc9x2pBnPR+WyFS2CnT
	wSE+5vmSkVWMi3Y/Bv6AFfcWw/QYUZ0qrbZpU1wRQVk5nK8fxG1enB5uYx9cH/W3vAo
	zP1PsU90Qof+kHKzRqLpe/ZE0HWU218EGOG52GdQ=
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: stable@vger.kernel.org
Cc: seanjc@google.com, pbonzini@redhat.com, josef@toxicpanda.com, 
	amirmohammad.eftekhar@cispa.de, kvm@vger.kernel.org
Subject: Please apply 809f39842c17 to 7.3.y, 6.18.y, 6.12.y, 6.6.y and
 6.1.y
Message-ID: <010001a2d4501564-0a7d9860-9e2e-4aea-8083-caca7546ae10-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 2 Jan 2027 02:52:27 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.11.139

Hi,

this mainline commit is tagged for stable, but I can't find it in a stable
release or in the queue:

  809f39842c17 ("KVM: nVMX: Clear nested.smm.guest_mode when freeing
  nested state")

Please apply it to 7.3.y, 6.18.y, 6.12.y, 6.6.y and 6.1.y. It fixes a NULL
pointer dereference in KVM. Its Fixes: commit is from v4.19, and it is in
mainline since v7.4.

It applies to 7.3.11, 6.18.71, 6.12.124, 6.6.167 and 6.1.197 with line
offsets only. I tested the last four: they crash without the commit and no
longer with it. 7.3.11 is only compiled.

Thanks,
Ahmed
