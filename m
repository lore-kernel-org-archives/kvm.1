Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878789;
	b=BGlC0jTcvJ1/wTL2faP787fL28tzAb47T0VuuFaFhP3Vur0ACN4LroPsZxz0TrLOKR6y
	 TbZZDX+ZvRif48CMVfn9jGPq9qcOwT1ZG0u03dGNvGmvlj5/Duw53O5Abh/x1E9m95WNq
	 kflmqA4KFfUZHgPZuhzs9wI7909xppkc0BTyLUFgQGFWBEdGcaaHUU8BVcSI7+es1tixq
	 zzIGGU+ysZKfZQV2eBpr8YkzbDNVROIzPSvCGZWj3NpNhqu3TxzXlm4F8sWYQi3arIXIb
	 RzO1/BdGmUzFQjESJRjsPsXubfASMfIBLJEk4H3okSD76XMeY96+npv2AiurfqIM6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
	b=uJYozhKzhEdRNUufPymoTAXubDJWGHNfJa6J1aUqqx5bY0QvLJWNc1JZjTqn/SLeyVw3
	 z4j4M1KjqNYd//934YMYzH1Vpauba9praEghViByixh4LNpyvvvndS3sXn1V14S5bWAW7
	 U/Jppc/fjtQU08AvsF+kbFAasHhP51exdKwYh4GfujDlIeLF8OV6odgAZSUlwyw4RIrUe
	 NNznoh9xMDmPnoZ0Mp0VmaYZLMLKTSUEJR3uX2W7QU78kOaVRNBb2yl3k941DgrSs3SGx
	 nLiZ2WQE+/c092/mqkHErcBjvtVGpkoCyN7DGNTa8lvFpzZHBu1r7MWCq0FTsYqVqYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzBCzCMQ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61869606A683
	for <kvm@vger.kernel.org>; Sat,  2 Jan 2027 08:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61869606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hzBCzCMQ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa42d64daso15649074eec.0
        for <kvm@vger.kernel.org>; Sat, 02 Jan 2027 00:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878788; x=1799483588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
        b=hzBCzCMQCJUr2bCvIyStLK203/yCHUcAdqAWjMckCcb6VOpe2Fz2PG4po2kRMH+3m2
         l2MpLKybTJYIRWi4wzQSPyGFiL05DemwFKnO+LD9C1kd7ginz/Hk5Nvp+2TlDPbjBCKS
         mtzHUDkMqE3y8LPIRX9Bcfve8uvefUF/TInVzKelMMIlC1OMMDnktjRGz61lrLzxD9Ka
         4wwYuQpnFK/HYjEH56OxjrVNVUOe1U1cqSdXoDZexIf9YyqQ2E1Z4zeY91qBDMUv3uQR
         MwjFuquxN/y11nJHSaC6YBGaxUVRt1rp64I1eezF/GRryXSRHEkql/KxESMI9WkMEwwv
         HTVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878788; x=1799483588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vF48Wpk7RSCCyFrLumzLtGWg4rZHi0sZ9CzL7mP2bKA=;
        b=O0ka4ht1GiUwhc59yjW8S45NLzU5MmpKMkuIUydDUHGZ3k08+wiZz77nXZMAhJRRpW
         v63a2U5nE7KKI04+LBqPv8EH9JTNs7FmQYkVNJKHaUVhiQvib7S3WNa624QRD6SatdFF
         UuDQH5Bs4RNhOYu0KYdy1FCbeOZmnYQ7E6N8wcRGwe0TakBJCoRrj6HZ+PHjO8mnVFvZ
         M9ls29OiwWVZy889XVVqoTcltGBMeenbKsPI66QZ55iI9AtFxx0tFojPxl9piumS3WNe
         aFBjbwxxtgto5O6clDVTyBn8tm/FuqjEv0Yoq8056gJFb/CrKY0RuG73NBXLlK/zUACn
         cEgw==
X-Forwarded-Encrypted: i=1; AL+hErGG+Z/H3TY1C+O/eNT8//SrVRvYWTX50/JqvuitvLdou9ZRRRRM1KsXkpVveYNyZHsE9Bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkdgKJPRDECGImuA7+2XFz9YZHVYqxZG2Eu9KyHttx/3g+fwPc
	vxNOc8SU/OJiW/3KXbMp+WWFxqThOjoxNaGDRHt9XSoLtFA6fsSigwEg
X-Gm-Gg: AZFdTZcNOY2YjKTH7NUaTddMMG+Kyj91MhovADVqGNYzso19/ALPSkflVNLTjajYzXs
	0cONxZ/WPaqME5PKkhnUpzye/9HHwaPv4e0zyt15QcJgIBFmNr/Uo3scjFOTXxrp0RY4z3kOUyK
	6uwyH02HIShBsrqJSV0gSjoVocjYuVRnev2noSQ7DH3eGG9ZlwAMFFKDrHEB3FEPbjKhtcZCwA0
	DgnRtANB0e09y+ftlVX/AwcWRw5UoEf4eki3zBlW5CPzyshGNMHpsoFo4YloXYBuS9H+Sk60mG4
	Wr1XJJpPxi5qISvgThWr7/8r894Njt3keP1s+PVof90BtRuUGheB+Ek4lDL0KUVyeYtaRPukzY8
	mBe4JA/NT6fIDdt5AJerLyJdU/MlKOLvsFBvEBM05J4AR0VtG8YDa5pMBwoTKrlQLdS56/iVn8/
	Poi2MZzCoxvQT128QkrL5JLGBBB5k8yvInWJmqesZrgSZRVm5D12W4x/eE33UlDx56LyWbb0kLK
	Wsxsgty27IZh780jUf6anE/xEsP+5MHwJi9kRSpKWPjekDLo8vSyr+rI3bq+UgafE6iUA31JE+7
	uKJRrejvnV7B9xtGC4yA2Vl5TVFbJZi7zsqz
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr49867983eec.1.1798878788164;
        Sat, 02 Jan 2027 00:33:08 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm53551921eec.5.2027.01.02.00.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:33:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Sat,  2 Jan 2027 16:33:02 +0800
Message-ID: <20270102083302.642056-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <010001a2d44ffeff-e9f60ba3-f042-4ff8-a87c-1acec0797527-000000@email.amazonses.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com> <20261231214027.3330766-1-0xbeac@gmail.com> <010001a2d44ffeff-e9f60ba3-f042-4ff8-a87c-1acec0797527-000000@email.amazonses.com>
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

On Sat, Jan 02, 2027 at 02:52:22AM +0000, Ahmed Abdelfattah wrote:
> It is the same problem that 803b45f83129 ("vhost: synchronize worker
> freeing on vhost-net teardown") fixed for vhost-net. Would you like to
> send the patch again? Sashiko is right about the Fixes tag, I think: it
> should be 228a27cf78af, as 5efd97e6f0c7 only added the parameter.

Thanks for digging into this and reproducing it!  I missed the
target_completion kworker -> vhost_scsi_release_cmd() path when I took
5efd97e6f0c7's assumption at face value.

I also reproduced the same slab-use-after-free on READ completion with
a delay before worker->ops->wakeup() and verified it is gone with
sync=true.  I will resend as v2 shortly with the updated explanation
and Fixes: 228a27cf78af.

Regards,
Yuansheng
