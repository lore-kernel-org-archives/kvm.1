Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797554093;
	b=Vpl2isjKPQY47ZcmHrNdMS8tvhLavjtWiz7vvh/7Ivl2PvKMlrmqnXCx9+uz1Pn0So7E
	 hnXTqIzz8KlS2diBQx4PT7/XuOHnTLa1imNZg3IW5sZgkCy89GYTjamSVrfbBPaxbiLmk
	 M1LZIQ1evmNV3E1TITuU26plRe0m/G1b4lHwQx2o0/Yfnupu1KTwZtgUS5nGV/NybI8Oy
	 wZK2GU5TNUTmr/zftQpZi3YuW1Qswe10yBPCZLOEBJTzUg1zIjLzctRvi4R5gI9WpsiIh
	 bX8fp7qg8YV/xpmEYy/Wj7Um8F/UB2eZLmDCqaJfUgugH8uCkwIyzT3yNdZDK/Ib3MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
	b=tZ8DOtK+KyACx2OTeVw3YBvje0Y5BhVsbEmm9XRcUOP0AMhxULOhNB1CWsH6GJ82F9q7
	 CLj+LtuECpy2zjKPkNjOdFYJr7/Z+no3LAoVtmEhirXeI9EESASiAlgP2sfHVa7HEoyRk
	 jEkhJWy1dxqiGgzKxuIUWpBIlxUY7HBy/1KhpIQr7+4ccTuajo9KN3InO5Z8sEyF2hFlv
	 JatjGHW3JGNEKGs09eOgOqt0rew4eJbNNXeTbJBbYFcecWxyknXmGd06uVZzXfR4KZqYb
	 xtSSCuz3WQQggl07z//zkj98h7gnhkoD2C50RFWj/aUmy//Y2Gw6lWiW6+OaB4fkr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB622606A32C
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 00:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB622606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7g5QU3L
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243cfe7ea3so11794676d6.1
        for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 16:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797554092; x=1798158892; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=W7g5QU3LTThvBBb0JU1VOWpVcOOsqO6jQvQ7narAJF1W1UvkY2JdyHNRuBkNIfv2Lh
         ddFsK9wTfAgOPqn1l0dUyFv6Vv7oZ9Rh25z2uxBcJoVOi6s834kII1cf1hcpSeeBKynq
         ls+MaFWhNKChxOU6/+y3ltb1EnWpMOOVfWdFFC+OTRPQOCBctSuyzVwJZrQNEHySp9fD
         nU0p2o44zvDPwlcRhfhE7ERoygtVSu9JyulI4Ugaqar4RWF9mGMQnGLJbn5SrNzd+OzV
         ZnNGzdqnSByPzdRuPPm/Jqh+KNJPWSrnQykgTMLZP5KhZz61w6x/148+aHifNqUTCCVA
         QEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554092; x=1798158892;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1HSo4kz374vftAjO3AVLyYt1A//YfluIIAhhGiSvgE=;
        b=rl5B8bpgqFZhiXblL9yNpoEZ7T/F0xpZKnguTV2Lc20zwc3BF3ECOGGvqKoNiiTwje
         yOgbRYjJUZjOO235taQgtohjSi+f+T9ehA9YwY1kHo1ALdynjZL6vreLRfMWrpbdo2Rt
         RaU5asHHMb3tpn+LJiFsSZL6WBPAMSaPP+8Zi6/2VbJibFSXOw/5SK++rbHB2JCGerww
         08OluvEiA1p4+XWsHBAvmmpnI9PwwXwcoBIqURkD7GpLUvOGA9Q9p4whXJ4MB+vSDL8M
         5VgD576rTJLQFvoLfGu0kBSt6KfvBrKAKbAf3+RLvz89cRgEuOOjO/fbijEZFiASI+Hj
         wtEw==
X-Forwarded-Encrypted: i=1; AL+hErEWIL4/zk/PpGTIoFgFU0ajI9UoBiqmXD1ads0PNz416ucCxEzX9rwePqQ0VQlUBFcqK/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkmQSV9snz5CgwNLHpx9oAfqe1JZJlmlrl3VOO9N7nDL32pnDz
	7l10sQ1pUjKi6JU9lPIxl86NMmBFejNU+NHv1GW2afUlQaXzyBwB/yX6
X-Gm-Gg: AZFdTZdJWqLJtgLx2zgt8H27uCGBq3dluvAFUGsJ1ynSQPspn2etBmiBb8Eucvx4611
	qfeRbk1guTRd8KQ3pEIZFGYSTl60MNyLO2VQIFjlEegLR75pkdZ1jVxRYcKi9jCf94/WaS517/g
	VYrvV5RcqZ17icRXlCurbG9e6+v3aLf6M4fkwsbMlpG6B9nq2laqm/AezYoQTpXZMjQFxnGBZjC
	/0WiCemp/6IzDgoBYbfRQew1X+Oc+fzs44ubSEsgyRhWAPZCpT7NYTzyA0qJ4kJqUDrMZvtcarT
	3gvsgbsw9dfXhUqL7Riz3xAJdIMAtHTGQoyg652A9avGEkXZ7qw+OM8oKW448sePc+LUMNS6FQm
	nyOlljkmmj2Yt8LkDdNk9gX0t6JHcsAewlXdmlx5r5zEjtReK6x8FT2epeEDIdJKB9/S5BTHzqq
	cN/la73ty2U06Jt65SJNTZNOuPXkjpuSqtsJr2rEkY0skP0gSuu1kfvw3bxTgNeC+PfIbQBQk4s
	jTAjbuO3RqZjINrZSdOLuni5aS3EX931T6EuOemS8G7eFyP0AKr6GZtZbYxoChSq+uYvAHbRuTN
	wI8GGWTKn3A8EDNsIYmlnxB9vmrTp3MnkAx5JyKi1IsBAarJrGTDng1b4mrdSgWftxo2SiKIUem
	xSfmk8uxTeR4gShqJ9r9ennSDVgkvsun1EyFXFu5pX41D6JU=
X-Received: by 2002:a05:6214:5f05:b0:923:decb:89b3 with SMTP id 6a1803df08f44-9245336f4b3mr72980596d6.22.1797554091755;
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92435824798sm56914146d6.32.2026.12.17.16.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:34:51 -0800 (PST)
Date: Fri, 18 Dec 2026 03:34:49 +0300
Message-ID: <68dd59dfd04fb43c61d2d1ddfbaf9984.ndokutovich@gmail.com>
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?utf-8?Q?P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
In-Reply-To: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
 <20261217164132-mutt-send-email-mst@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Thu, 17 Dec 2026 16:41:52 -0500, "Michael S. Tsirkin" <mst@redhat.com> wrote:
> And? What happens then?

Hi Michael,

The wrong offset reaches the VDUSE backend through VDUSE_IOTLB_GET_FD /
VDUSE_IOTLB_GET_FD2 and makes the backend access the wrong part of the same
backing file.

I reproduced this on an i386 kernel (7.4.0-rc7-00213-gf6d1bb828be5, same
tree with and without the fix) with a VDUSE block device and vhost-vdpa in
VA mode.  A tmpfs file contains 0xaa on page 0 and 0xbb at file offset
4 GiB; one 4 KiB page at file offset 4 GiB is mapped MAP_SHARED in the
vhost-vdpa owner (pgoff 0x100000) and registered with VHOST_IOTLB_UPDATE.
VDUSE_IOTLB_GET_FD then reports:

  before: offset 0x0, and mmap2() of the returned fd at that offset reads
          0xaa (page 0) instead of 0xbb (page at 4 GiB)
  after:  offset 0x100000000, and the same mmap2() reads 0xbb

I also mapped the returned fd MAP_SHARED with PROT_WRITE and wrote 0xcc at
the returned offset: before the fix the page at file offset 0 changed
(file low=0xcc, high=0xbb), while after the fix the page at file offset
4 GiB changed (file low=0xaa, high=0xcc).

vduse_domain_set_map() copies map_file->offset into the device IOTLB and
vduse_dev_iotlb_entry() returns it to userspace; this is the same mapping
documented for VDUSE backends in Documentation/userspace-api/vduse.rst
(iova_to_va()), where the returned fd is mapped at entry.offset.  A VDUSE
backend using the returned fd and offset therefore reads and writes the
wrong part of the backing file (4 GiB earlier in the backing file in this
test).  Both VHOST_IOTLB_UPDATE and VDUSE_IOTLB_GET_FD succeeded in both
runs.  Device reads from guest buffers can therefore silently fetch the
wrong data, and device writes can corrupt unrelated data in the file.
Eligible shared file-backed mappings whose VMA starts at a file offset of
4 GiB or more hit this in the 32-bit vhost-vdpa VA path (e.g. an owner
mapping a window into a larger shared RAM file).  Only 32-bit
kernels are affected.  I can send the small freestanding i386 reproducer
if useful.

Thanks,
Nikolai
