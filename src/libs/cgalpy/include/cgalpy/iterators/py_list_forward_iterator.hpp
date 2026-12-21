// Copyright (c) 2019 Israel.
// All rights reserved to Tel Aviv University.
//
// SPDX-License-Identifier: LGPL-3.0-or-later.
// Commercial use is authorized only through a concession contract to purchase a commercial license for CGAL.
//
// Author(s): Efi Fogel         <efifogel@gmail.com>
//            Utkarsh Khajuria  <utkarshkhajuria55@gmail.com>

#ifndef CGALPY_ITERATORS_PY_LIST_FORWARD_ITERATOR_HPP
#define CGALPY_ITERATORS_PY_LIST_FORWARD_ITERATOR_HPP

#include <cstddef>
#include <boost/iterator/iterator_facade.hpp>

#include <nanobind/nanobind.h>

namespace py = nanobind;

template <typename T>
struct py_list_forward_iterator :
  boost::iterator_facade<py_list_forward_iterator<T>, T, std::forward_iterator_tag, T> {

  py_list_forward_iterator() = default;

  py_list_forward_iterator(const py::list& lst, bool isbegin = true) :
    m_list(lst), m_index(isbegin ? 0 : lst.size())
  {}

  void increment() { ++m_index; }
  T dereference() const { return py::cast<T>(m_list[m_index]); }

  bool equal(const py_list_forward_iterator& o) const {
    return m_list.ptr() == o.m_list.ptr() && m_index == o.m_index;
  }

private:
  // Keep the list alive and let iterator copies advance independently.
  py::object m_list;
  std::size_t m_index = 0;
};

#endif
