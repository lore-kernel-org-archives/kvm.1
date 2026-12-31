Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713821;
	b=kg0wLNj5/emLedatZXJbVnAYV0rnyhqWvQWxeRAuZYZANWpfjvyxhlyQPMBRiv5Db1ZE
	 vicMpa5gb818fD8cCB2Q3U2wywOsTlk9OgcRbSFsgak7OWSPJbJpY/Maq+42loIImXEqg
	 CX6RClamo3XuW313qPmmrzR/1Q2hHtBpO2AKA1THL/llrWUyliQ6lWpSpppOAq0SCZgbh
	 mifhEpYJUHew9wDR7JtQlmV0sS5tuIEo7JUErnOLe1xIqWcTuGeNI/sqOBjaFqaCG/+Hf
	 zETItUA3GaBlk5d9XvTwDKlp81Ih8iokuc1rV+JfxtrQ7r+sV+1bcLi8WNd88u5aAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:Subject:
	 Content-Language:From:Content-Type:Content-Transfer-Encoding;
	bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
	b=TOxxVfCiTsi8PZeGh4urUosV1l94G9GV11bNI8ltRWTevPmcKCmZ5ri+xuYUCrASegWQ
	 6G4jXTxhFD9xvLpR/3LalBT0PvELBzNUe3viSsU0JbXFiOvBX6HQetRUcNaVxcx4GaMu/
	 /qOCbBjUUQ8iNBbw0kwr5O7OctbfXZfpyjJC+DvrOSmjQE5ttlnSuiL5UmTxekjGAo5cW
	 sPJ6lqIY7SFKez8CkJPAA/ilU1cZYKnD/1Bkyw0Jv/z3yyW7wl2setYJJIDN7JwOUj08z
	 GoMdWwCYN8KA8bXR/Dtjm5rHaH5058uvwD1nySSXpMBgErXT5pqiSs/A7NHXwLsrXwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C02606A690
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 10:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C02606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oxe3OO2G
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f732d3cfc3so11921485ad.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 02:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713820; x=1799318620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=oxe3OO2GN18BXtA1BIzpSjpCs0BvN52Lq8P2bPJfaMSoDoC1xdFxB8sj06cbI9f/N1
         YbIMwUXRMxZlDddWG+dfrWKGwooipkuLrKBnJiAqShYcCvShcx8b8OP3n4F+QV28bgXd
         apr02siIMfz/0vGrihztVMku46k4FsvPjfZRMYHLnh0N7sWOl1W403f5RVHSakhpAW4u
         h8HPntYQ9kcscmLJsjevNG6I3zNxJbs4L0zMnZNyhbJykp89lRowmq0GHBkLnvaPf0+1
         RLY+JNSAFkeJXCIs0rcLdwFwRUCMy4ve8XnhVNvb7q08HfvP/syYc9Zq9+bH2+7lggoN
         6SqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713820; x=1799318620;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2BdMNIz4mMH5td6diBzh+1NoM9EtHC7a0O/rdM5qwG8=;
        b=pazpzvHst5WWf6RsrLujqknfeVGpmtBt8yZNfAAac73O/ABqnYenyQjNdvTc8Vi7DA
         XPE1TJmmq+jIv0MF2ALuSt+yVDTrPXMipUzfxxj77gclC01GJPvn7JunEqgUmFKaAsGN
         4/xsyQo9nUbzOudwsSX7oksVCj50ACCpoUOM0kW9JLZ/0fVlMmKs6ryulpzVIAStIbKy
         +8wo0I5CrTGZxyIqRa39XEaP9i65p/YUk47wpPmFIq1hsm1hiByAhIQ72C+kXplwFPBn
         tmBT39LRqe7lR3LYBIvoho1tK+SpQbrt7805TYN+Q3S+5vB0T/Roul8t5fxH+CQejmX4
         QrhA==
X-Forwarded-Encrypted: i=1; AL+hErFhgcdrX5FxuZod+tGuAegr0PlPiTwV/JZjWoZz/EH4OrIvThLnYt6g5J/Z1GHuZrgiie8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH60XMaMLJ3NnPTmw9RKs3nkhMNGI3+wnVe3rUtiURhJw8sxApL
	z6qRbYvfiFrvcIvFd6KyfJ+rtOsqzjTJ9aQC7wNoMAZiJIcEOcWZOMlR
X-Gm-Gg: AZFdTZctJmW8HjAR7feloxdxHK1t5JLZdjkjsr9TGJCtde8Kctx23s78FaeIBWrjQbK
	gBXr8zw67G9iGxsk+7sVkEx2wr5OUvezCOKbzPz+KPUeqasxBVvEjWEbhS7CwhMMBx9QIrWB19H
	y7n2CktshWojAYITvySzuv886B87niEE6lYQUXRUnYIqpQfBqtB1OjvcxlzL2nK/O62iQMJKe3G
	gYPwlzMm6CR9cBXZmzpKhFzQBdXa+G2FGoqC56x8laPwUMRDpjB9E2OVM0snVkLljlK+cV3J9cj
	Kr/oRywRUcmR8EKou0rJNLoyk3+tSQ7mhs6RhTCT8SPsBV1pfUHxyctJ40/lqsLGZFPZirK5kcT
	SvrC5+Sft9000p8AC5WF5Fw7WEJqiyOtvc3urXUZ9ZpdVgSSbRg/u5u9kbrx+1ub/6EwLIEl5/k
	+0oNRumP8qOCJnedssOlDFo1FiV5HPuVRq91VIa8QvqzXwlobkgCEBN6jwXHTtL5hzn/O/htVyk
	0HbO44pvp//RmP8tqH8WNSv0vaOe486llL+43lt576S0bkfXdpajN7TdnjVa9DQJLK2SD1b1xth
	xS19DRbN5eLGwTqPiMmdZyjeDsNbu+7eoxYnSAc8JwQDP0nlKBnrLxbJsZ9P3KAt/TLrRxJ90FU
	5qlWs8YDcWrl0v5mWb2MjtS/ND1Qhlgp9kbEdWzg/BS4=
X-Received: by 2002:a17:902:db0a:b0:2f7:202b:1da9 with SMTP id d9443c01a7336-2f7722cff4dmr394937685ad.2.1798713820338;
        Thu, 31 Dec 2026 02:43:40 -0800 (PST)
Received: from [192.168.29.105] ([49.43.117.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212449sm248324675ad.25.2026.12.31.02.43.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 02:43:39 -0800 (PST)
Message-ID: <1090bb48-924d-4582-b090-1d705f69e931@gmail.com>
Date: Thu, 31 Dec 2026 16:13:33 +0530
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: sgarzare@osdev.it, edumazet@kernel.org
Cc: stefanha@redhat.com, bobbyeshleman@meta.com, mst@redhat.com,
 pabeni@redhat.com, kuba@kernel.org, netdev@vger.kernel.org,
 virtualization@lists.linux.dev, kvm@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] vsock/virtio: SEQPACKET connection closed after 456
 small messages
Content-Language: en-US
From: Rahul Kumar Rai <learn.rahul.rai@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 6.18.71 and 7.4, all 456 send() calls succeed, but the first
recv() fails with ENOBUFS. With 455 messages, all 455 arrive.

This is AF_VSOCK/SOCK_SEQPACKET over vsock_loopback with default
buffer sizes. Each message is 100 bytes. The receiver waits one
second before reading.

Ubuntu mainline kernels under QEMU, 456 messages of 100 bytes each:

  kernel     sent    received
  7.0-rc4     456         456
  7.4         456           0  (ENOBUFS)
  6.18.71     456           0  (ENOBUFS)

In a separate run with 2,000 messages of the same size, 6.18.0
received all 2,000 and 6.18.71 received none. I haven't bisected it.

The sender has used only 45,600 of 262,144 bytes of credit, but the
receiver also limits the number of packets to
buf_alloc / SKB_TRUESIZE(0), which is 455 here. From reading the code,
059b7dbd20a6 ("vsock/virtio: fix potential unbounded skb queue") added
that check and a4f0b001782b ("vsock/virtio: reset connection on
receiving queue overflow") resets the connection when it is hit.

2a12c05aef21 ("vsock/virtio: collapse receive queue under memory
pressure") doesn't help here, because it leaves packets marked
VIRTIO_VSOCK_SEQ_EOM alone. That is every packet in this test.

Do you see it the same way?

I can share the test script. AI assistants helped with the analysis,
test and write-up.

Thanks,
Rahul
